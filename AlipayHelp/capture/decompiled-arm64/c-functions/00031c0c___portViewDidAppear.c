
/* WARNING: Function: _objc_storeStrong replaced with injection: _objc_store_fixup */
/* WARNING: Function: _objc_retainAutoreleasedReturnValue replaced with injection:
   _objc_retain_fixup */
/* WARNING: Function: _objc_retainAutoreleaseReturnValue replaced with injection: _objc_retain_fixup
    */
/* WARNING: Function: _objc_storeWeak replaced with injection: _objc_store_fixup */

void _portViewDidAppear(ID param_1,undefined8 param_2,byte param_3)

{
  undefined1 uVar1;
  byte bVar2;
  undefined *puVar3;
  bool bVar4;
  bool bVar5;
  ID IVar6;
  ulong uVar7;
  dispatch_time_t dVar8;
  ID IVar9;
  ID IVar10;
  long lVar11;
  double dVar12;
  double extraout_d0;
  long local_ac0;
  long local_a68;
  long local_a28;
  long local_9e8;
  long local_980;
  long local_940;
  ulong local_8d8;
  ulong local_8d0;
  long local_8a8;
  ulong local_810;
  ulong local_808;
  long local_7b0;
  ulong local_758;
  ulong local_750;
  undefined8 local_700;
  undefined *local_630;
  undefined4 local_628;
  undefined4 local_624;
  code *local_620;
  undefined *local_618;
  undefined8 local_610;
  byte local_601;
  long local_600;
  ID local_5f8;
  ID local_5f0;
  undefined *local_5e8;
  undefined4 local_5e0;
  undefined4 local_5dc;
  code *local_5d8;
  undefined *local_5d0;
  undefined8 local_5c8;
  byte local_5b9;
  long local_5b8;
  long local_5b0;
  undefined *local_5a8;
  undefined4 local_5a0;
  undefined4 local_59c;
  code *local_598;
  undefined *local_590;
  undefined8 local_588;
  byte local_579;
  long local_578;
  long local_570;
  undefined *local_568;
  undefined4 local_560;
  undefined4 local_55c;
  code *local_558;
  undefined *local_550;
  undefined8 local_548;
  byte local_539;
  long local_538;
  long local_530;
  undefined *local_528;
  undefined4 local_520;
  undefined4 local_51c;
  code *local_518;
  undefined *local_510;
  undefined8 local_508;
  undefined *local_500;
  undefined4 local_4f8;
  undefined4 local_4f4;
  code *local_4f0;
  undefined *local_4e8;
  undefined8 local_4e0;
  byte local_4d1;
  long local_4d0;
  long local_4c8;
  undefined *local_4c0;
  undefined4 local_4b8;
  undefined4 local_4b4;
  code *local_4b0;
  undefined *local_4a8;
  undefined8 local_4a0;
  byte local_491;
  long local_490;
  long local_488;
  undefined *local_480;
  undefined4 local_478;
  undefined4 local_474;
  code *local_470;
  undefined *local_468;
  undefined8 local_460;
  undefined8 local_458;
  undefined1 auStack_450 [8];
  long local_448;
  long *local_440;
  ID local_410;
  undefined8 local_408;
  byte local_3f9;
  long local_3f8;
  long local_3f0;
  undefined *local_3e8;
  undefined4 local_3e0;
  undefined4 local_3dc;
  code *local_3d8;
  undefined *local_3d0;
  undefined8 local_3c8;
  undefined *local_3c0;
  undefined4 local_3b8;
  undefined4 local_3b4;
  code *local_3b0;
  undefined *local_3a8;
  undefined8 local_3a0;
  undefined8 local_398;
  undefined8 local_390;
  undefined1 auStack_388 [8];
  long local_380;
  long *local_378;
  ID local_348;
  undefined8 local_340;
  undefined *local_338;
  undefined4 local_330;
  undefined4 local_32c;
  code *local_328;
  undefined *local_320;
  undefined8 local_318;
  byte local_309;
  long local_308;
  long local_300;
  undefined *local_2f8;
  undefined4 local_2f0;
  undefined4 local_2ec;
  code *local_2e8;
  undefined *local_2e0;
  undefined8 local_2d8;
  undefined1 auStack_2d0 [8];
  long local_2c8;
  long *local_2c0;
  ID local_290;
  undefined8 local_288;
  byte local_27a;
  undefined1 local_279;
  ID local_278;
  bool local_269;
  undefined8 local_268;
  ID local_260;
  byte local_253;
  byte local_252;
  byte local_251;
  undefined *local_250;
  undefined4 local_248;
  undefined4 local_244;
  code *local_240;
  undefined *local_238;
  undefined8 local_230;
  ID local_228;
  undefined4 local_21c;
  undefined *local_218;
  undefined4 local_210;
  undefined4 local_20c;
  code *local_208;
  undefined *local_200;
  undefined8 local_1f8;
  ID local_1f0;
  byte local_1e1;
  ID local_1e0;
  undefined1 local_1d1;
  double local_1d0;
  ID local_1c8;
  byte local_1b9;
  undefined8 local_1b8;
  ID local_1b0;
  undefined1 auStack_1a8 [128];
  undefined1 auStack_128 [128];
  undefined1 auStack_a8 [128];
  long local_28;
  
  local_28 = *(long *)PTR____stack_chk_guard_00124230;
  local_1b9 = param_3;
  local_1b8 = param_2;
  local_1b0 = param_1;
  (*_originalViewDidAppear)(param_1,param_2,param_3 & 1);
  IVar6 = AFStepSimulator::shared((ID)PTR_AFStepSimulator_001417c0);
  AFStepSimulator::installAvailableHooks(IVar6);
  (*(code *)PTR__objc_release_00124188)(IVar6);
  local_1c8 = _urlFromController(local_1b0);
  IVar6 = AntForestManager::sharedInstance((ID)PTR_AntForestManager_001416e8);
  dVar12 = AntForestManager::lastSilentTaskTransitTimestamp(IVar6);
  (*(code *)PTR__objc_release_00124188)(IVar6);
  local_1e1 = 0;
  bVar4 = false;
  local_1d0 = dVar12;
  if (0.0 < dVar12) {
    local_1e0 = NSDate::date((ID)PTR__OBJC_CLASS___NSDate_00141768);
    local_1e1 = 1;
    NSDate::timeIntervalSince1970(local_1e0);
    bVar4 = extraout_d0 - local_1d0 < 10.0;
  }
  if ((local_1e1 & 1) != 0) {
    (*(code *)PTR__objc_release_00124188)(local_1e0);
  }
  local_1d1 = bVar4;
  if ((bVar4) && (uVar7 = _isSilentTransitTaskURL(local_1c8), (uVar7 & 1) != 0)) {
    uVar7 = _objc_opt_respondsToSelector(local_1b0,PTR_s_view_00140eb0);
    if ((uVar7 & 1) != 0) {
      local_1f0 = objc_stub::view(local_1b0);
      objc_stub::setAlpha_(local_1f0,DAT_000ec3a0);
      objc_stub::setHidden_(local_1f0,1);
      local_1f0 = 0;
    }
    dVar8 = _dispatch_time(0,2500000000);
    puVar3 = PTR___dispatch_main_q_00124240;
    local_218 = PTR___NSConcreteStackBlock_00124210;
    local_210 = 0xc2000000;
    local_20c = 0;
    local_208 = ___portViewDidAppear_block_invoke;
    local_200 = &___block_descriptor_40_e8_32s_e5_v8__0l;
    local_1f8 = (*(code *)PTR__objc_retain_00124190)(local_1b0);
    _dispatch_after(dVar8,puVar3,&local_218);
    (*(code *)PTR__objc_release_00124188)(puVar3);
    local_21c = 1;
    local_1f8 = 0;
  }
  else {
    local_228 = AntForestManager::sharedInstance((ID)PTR_AntForestManager_001416e8);
    uVar7 = _isEnergyRain(local_1c8,local_1b0);
    if ((uVar7 & 1) == 0) {
      uVar7 = _isPkOrChallengeURL(local_1c8);
      if ((uVar7 & 1) == 0) {
        local_251 = _isEarnEnergyURL(local_1c8);
        uVar7 = _isForestHomeURL(local_1c8);
        local_252 = 0;
        if ((uVar7 & 1) != 0) {
          local_252 = local_251 ^ 1;
        }
        local_252 = local_252 & 1;
        uVar7 = _isSelfForestHomeURL(local_1c8);
        bVar2 = 0;
        if ((uVar7 & 1) != 0) {
          bVar2 = local_251 ^ 1;
        }
        local_253 = bVar2 & 1;
        local_269 = false;
        bVar4 = (bVar2 & 1) == 0;
        if (bVar4) {
          local_700 = 0;
        }
        else {
          local_700 = _forestBridgeFromController(local_1b0);
          local_268 = local_700;
        }
        local_269 = !bVar4;
        local_260 = (*(code *)PTR__objc_retain_00124190)(local_700);
        if ((local_269 & 1U) != 0) {
          (*(code *)PTR__objc_release_00124188)(local_268);
        }
        local_279 = 0;
        bVar4 = false;
        uVar1 = local_260 != 0;
        if ((bool)uVar1) {
          local_278 = objc_stub::jsBridge(local_228);
          bVar4 = local_278 != local_260;
          local_279 = uVar1;
          (*(code *)PTR__objc_release_00124188)(local_278);
          uVar1 = local_279;
        }
        local_279 = uVar1;
        if (bVar4) {
          objc_stub::setJsBridge_(local_228,local_260);
          objc_stub::recordStage_(local_228,&cf_e);
        }
        IVar6 = local_228;
        puVar3 = PTR__OBJC_CLASS___NSString_001416d0;
        if ((local_253 & 1) != 0) {
          _currentForestHomeController = local_1b0;
          IVar9 = objc_stub::jsBridge(local_228);
          IVar10 = NSString::stringWithFormat_((ID)puVar3,&cf_e);
          objc_stub::recordStage_(IVar6);
          (*(code *)PTR__objc_release_00124188)(IVar10);
          (*(code *)PTR__objc_release_00124188)(IVar9);
        }
        bVar2 = 0;
        if ((local_253 & 1) != 0) {
          bVar2 = _shouldRevealLeafOnNextForestAppearance;
        }
        local_27a = bVar2 & 1;
        if ((bVar2 & 1) != 0) {
          _shouldRevealLeafOnNextForestAppearance = 0;
        }
        if (((local_253 & 1) == 0) ||
           ((IVar6 = objc_stub::enableWaterOnLaunch(local_228), (IVar6 & 1) == 0 &&
            (IVar6 = objc_stub::enableAutoCollect(local_228), (IVar6 & 1) == 0)))) {
          if (((local_252 & 1) != 0) && ((local_253 & 1) == 0)) {
            local_288 = (*(code *)PTR__objc_retain_00124190)
                                  (&PTR__OBJC_CLASS___NSConstantArray_00139220);
            _memset(auStack_2d0,0,0x40);
            IVar6 = (*(code *)PTR__objc_retain_00124190)(local_288);
            local_750 = objc_stub::countByEnumeratingWithState_objects_count_
                                  (IVar6,auStack_2d0,auStack_a8,0x10);
            if (local_750 != 0) {
              lVar11 = *local_2c0;
              local_758 = 0;
              do {
                do {
                  if (*local_2c0 - lVar11 != 0) {
                    _objc_enumerationMutation(*local_2c0 - lVar11,IVar6);
                  }
                  local_290 = *(ID *)(local_2c8 + local_758 * 8);
                  IVar9 = objc_stub::integerValue(local_290);
                  dVar8 = _dispatch_time(0,IVar9 * 1000000);
                  puVar3 = PTR___dispatch_main_q_00124240;
                  local_2f8 = PTR___NSConcreteStackBlock_00124210;
                  local_2f0 = 0xc2000000;
                  local_2ec = 0;
                  local_2e8 = ___portViewDidAppear_block_invoke_1962;
                  local_2e0 = &___block_descriptor_40_e8_32s_e5_v8__0l;
                  local_2d8 = (*(code *)PTR__objc_retain_00124190)(local_1b0);
                  _dispatch_after(dVar8,puVar3,&local_2f8);
                  (*(code *)PTR__objc_release_00124188)(puVar3);
                  local_2d8 = 0;
                  local_758 = local_758 + 1;
                } while (local_758 < local_750);
                local_750 = objc_stub::countByEnumeratingWithState_objects_count_
                                      (IVar6,auStack_2d0,auStack_a8,0x10);
                local_758 = 0;
              } while (local_750 != 0);
            }
            (*(code *)PTR__objc_release_00124188)(IVar6);
            local_288 = 0;
          }
        }
        else {
          _startForestHomeWhenBridgeReady(local_1b0);
        }
        uVar7 = _isPatrolURL(local_1c8,local_1b0);
        if (((uVar7 & 1) != 0) &&
           (IVar6 = objc_stub::enableAutoPatrolNew(local_228), (IVar6 & 1) != 0)) {
          objc_stub::setMonopolyDrawerOpened_(local_228,0);
          lVar11 = _rewardBridgeFromController(local_1b0);
          local_309 = 0;
          if (lVar11 == 0) {
            local_7b0 = _forestBridgeFromController(local_1b0);
            local_308 = local_7b0;
          }
          else {
            local_7b0 = lVar11;
          }
          local_309 = lVar11 == 0;
          local_300 = (*(code *)PTR__objc_retain_00124190)(local_7b0);
          if ((local_309 & 1) != 0) {
            (*(code *)PTR__objc_release_00124188)(local_308);
          }
          (*(code *)PTR__objc_release_00124188)(lVar11);
          if ((local_300 != 0) &&
             (uVar7 = _objc_opt_respondsToSelector
                                (local_300,PTR_s__doFlushMessageQueue_url__0013f460),
             (uVar7 & 1) != 0)) {
            objc_stub::setMonopolyBridge_(local_228,local_300);
            IVar6 = objc_stub::absoluteString(local_1c8);
            objc_stub::setMonopolyH5Url_(local_228);
            (*(code *)PTR__objc_release_00124188)(IVar6);
            objc_stub::recordStage_(local_228,&cf_eHrOb0WeQOb0WLub___);
          }
          dVar8 = _dispatch_time(0,300000000);
          puVar3 = PTR___dispatch_main_q_00124240;
          local_338 = PTR___NSConcreteStackBlock_00124210;
          local_330 = 0xc2000000;
          local_32c = 0;
          local_328 = ___portViewDidAppear_block_invoke_2_1965;
          local_320 = &___block_descriptor_40_e8_32s_e5_v8__0l;
          local_318 = (*(code *)PTR__objc_retain_00124190)(local_228);
          _dispatch_after(dVar8,puVar3,&local_338);
          (*(code *)PTR__objc_release_00124188)(puVar3);
          local_340 = (*(code *)PTR__objc_retain_00124190)
                                (&PTR__OBJC_CLASS___NSConstantArray_00139238);
          _memset(auStack_388,0,0x40);
          IVar6 = (*(code *)PTR__objc_retain_00124190)(local_340);
          local_808 = objc_stub::countByEnumeratingWithState_objects_count_
                                (IVar6,auStack_388,auStack_128,0x10);
          if (local_808 != 0) {
            lVar11 = *local_378;
            local_810 = 0;
            do {
              do {
                if (*local_378 - lVar11 != 0) {
                  _objc_enumerationMutation(*local_378 - lVar11,IVar6);
                }
                local_348 = *(ID *)(local_380 + local_810 * 8);
                IVar9 = objc_stub::integerValue(local_348);
                dVar8 = _dispatch_time(0,IVar9 * 1000000);
                puVar3 = PTR___dispatch_main_q_00124240;
                local_3c0 = PTR___NSConcreteStackBlock_00124210;
                local_3b8 = 0xc2000000;
                local_3b4 = 0;
                local_3b0 = ___portViewDidAppear_block_invoke_1973;
                local_3a8 = &___block_descriptor_56_e8_32s40s48s_e5_v8__0l;
                local_3a0 = (*(code *)PTR__objc_retain_00124190)(local_1b0);
                local_398 = (*(code *)PTR__objc_retain_00124190)(local_228);
                local_390 = (*(code *)PTR__objc_retain_00124190)(local_1c8);
                _dispatch_after(dVar8,puVar3,&local_3c0);
                (*(code *)PTR__objc_release_00124188)(puVar3);
                local_390 = 0;
                local_398 = 0;
                local_3a0 = 0;
                local_810 = local_810 + 1;
              } while (local_810 < local_808);
              local_808 = objc_stub::countByEnumeratingWithState_objects_count_
                                    (IVar6,auStack_388,auStack_128,0x10);
              local_810 = 0;
            } while (local_808 != 0);
          }
          (*(code *)PTR__objc_release_00124188)(IVar6);
          local_340 = 0;
          local_318 = 0;
          local_300 = 0;
        }
        if (((local_251 & 1) != 0) &&
           (IVar6 = objc_stub::enableAutoEarn(local_228), (IVar6 & 1) != 0)) {
          dVar8 = _dispatch_time(0,1000000000);
          puVar3 = PTR___dispatch_main_q_00124240;
          local_3e8 = PTR___NSConcreteStackBlock_00124210;
          local_3e0 = 0xc2000000;
          local_3dc = 0;
          local_3d8 = ___portViewDidAppear_block_invoke_1976;
          local_3d0 = &___block_descriptor_40_e8_32s_e5_v8__0l;
          local_3c8 = (*(code *)PTR__objc_retain_00124190)(local_1b0);
          _dispatch_after(dVar8,puVar3,&local_3e8);
          (*(code *)PTR__objc_release_00124188)(puVar3);
          local_3c8 = 0;
        }
        uVar7 = _isLotteryURL(local_1c8);
        if (((uVar7 & 1) != 0) &&
           (IVar6 = objc_stub::enableAutoRewardTasks(local_228), (IVar6 & 1) != 0)) {
          lVar11 = _rewardBridgeFromController(local_1b0);
          local_3f9 = 0;
          if (lVar11 == 0) {
            local_8a8 = _forestBridgeFromController(local_1b0);
            local_3f8 = local_8a8;
          }
          else {
            local_8a8 = lVar11;
          }
          local_3f9 = lVar11 == 0;
          local_3f0 = (*(code *)PTR__objc_retain_00124190)(local_8a8);
          if ((local_3f9 & 1) != 0) {
            (*(code *)PTR__objc_release_00124188)(local_3f8);
          }
          (*(code *)PTR__objc_release_00124188)(lVar11);
          if ((local_3f0 != 0) &&
             (uVar7 = _objc_opt_respondsToSelector
                                (local_3f0,PTR_s__doFlushMessageQueue_url__0013f460),
             (uVar7 & 1) != 0)) {
            objc_stub::setLotteryBridge_(local_228,local_3f0);
            IVar6 = objc_stub::absoluteString(local_1c8);
            objc_stub::setLotteryH5Url_(local_228);
            (*(code *)PTR__objc_release_00124188)(IVar6);
          }
          _NSLog(&cf__);
          objc_stub::recordStage_(local_228,&cf_hg__eQ__Lub_1__);
          local_408 = (*(code *)PTR__objc_retain_00124190)
                                (&PTR__OBJC_CLASS___NSConstantArray_00139250);
          _memset(auStack_450,0,0x40);
          IVar6 = (*(code *)PTR__objc_retain_00124190)(local_408);
          local_8d0 = objc_stub::countByEnumeratingWithState_objects_count_
                                (IVar6,auStack_450,auStack_1a8,0x10);
          if (local_8d0 != 0) {
            lVar11 = *local_440;
            local_8d8 = 0;
            do {
              do {
                if (*local_440 - lVar11 != 0) {
                  _objc_enumerationMutation(*local_440 - lVar11,IVar6);
                }
                local_410 = *(ID *)(local_448 + local_8d8 * 8);
                IVar9 = objc_stub::integerValue(local_410);
                dVar8 = _dispatch_time(0,IVar9 * 1000000);
                puVar3 = PTR___dispatch_main_q_00124240;
                local_480 = PTR___NSConcreteStackBlock_00124210;
                local_478 = 0xc2000000;
                local_474 = 0;
                local_470 = ___portViewDidAppear_block_invoke_1984;
                local_468 = &___block_descriptor_48_e8_32s40s_e5_v8__0l;
                local_460 = (*(code *)PTR__objc_retain_00124190)(local_1b0);
                local_458 = (*(code *)PTR__objc_retain_00124190)(local_228);
                _dispatch_after(dVar8,puVar3,&local_480);
                (*(code *)PTR__objc_release_00124188)(puVar3);
                local_458 = 0;
                local_460 = 0;
                local_8d8 = local_8d8 + 1;
              } while (local_8d8 < local_8d0);
              local_8d0 = objc_stub::countByEnumeratingWithState_objects_count_
                                    (IVar6,auStack_450,auStack_1a8,0x10);
              local_8d8 = 0;
            } while (local_8d0 != 0);
          }
          (*(code *)PTR__objc_release_00124188)(IVar6);
          local_408 = 0;
          local_3f0 = 0;
        }
        uVar7 = _isRewardTaskURL(local_1c8);
        if (((uVar7 & 1) != 0) &&
           (IVar6 = objc_stub::enableAutoRewardTasks(local_228), (IVar6 & 1) != 0)) {
          lVar11 = _rewardBridgeFromController(local_1b0);
          local_491 = 0;
          if (lVar11 == 0) {
            local_940 = _forestBridgeFromController(local_1b0);
            local_490 = local_940;
          }
          else {
            local_940 = lVar11;
          }
          local_491 = lVar11 == 0;
          local_488 = (*(code *)PTR__objc_retain_00124190)(local_940);
          if ((local_491 & 1) != 0) {
            (*(code *)PTR__objc_release_00124188)(local_490);
          }
          (*(code *)PTR__objc_release_00124188)(lVar11);
          if ((local_488 != 0) &&
             (uVar7 = _objc_opt_respondsToSelector
                                (local_488,PTR_s__doFlushMessageQueue_url__0013f460),
             (uVar7 & 1) != 0)) {
            objc_stub::setRewardTaskBridge_(local_228,local_488);
          }
          dVar8 = _dispatch_time(0,400000000);
          puVar3 = PTR___dispatch_main_q_00124240;
          local_4c0 = PTR___NSConcreteStackBlock_00124210;
          local_4b8 = 0xc2000000;
          local_4b4 = 0;
          local_4b0 = ___portViewDidAppear_block_invoke_2_1985;
          local_4a8 = &___block_descriptor_40_e8_32s_e5_v8__0l;
          local_4a0 = (*(code *)PTR__objc_retain_00124190)(local_228);
          _dispatch_after(dVar8,puVar3,&local_4c0);
          (*(code *)PTR__objc_release_00124188)(puVar3);
          local_4a0 = 0;
          local_488 = 0;
        }
        uVar7 = _isOceanURL(local_1c8);
        if ((uVar7 & 1) != 0) {
          lVar11 = _rewardBridgeFromController(local_1b0);
          local_4d1 = 0;
          if (lVar11 == 0) {
            local_980 = _forestBridgeFromController(local_1b0);
            local_4d0 = local_980;
          }
          else {
            local_980 = lVar11;
          }
          local_4d1 = lVar11 == 0;
          local_4c8 = (*(code *)PTR__objc_retain_00124190)(local_980);
          if ((local_4d1 & 1) != 0) {
            (*(code *)PTR__objc_release_00124188)(local_4d0);
          }
          (*(code *)PTR__objc_release_00124188)(lVar11);
          if ((local_4c8 != 0) &&
             (uVar7 = _objc_opt_respondsToSelector
                                (local_4c8,PTR_s__doFlushMessageQueue_url__0013f460),
             (uVar7 & 1) != 0)) {
            objc_stub::setOceanBridge_(local_228,local_4c8);
            IVar6 = objc_stub::absoluteString(local_1c8);
            objc_stub::setOceanH5Url_(local_228);
            (*(code *)PTR__objc_release_00124188)(IVar6);
          }
          IVar6 = objc_stub::enableAutoOceanTasks(local_228);
          if ((IVar6 & 1) != 0) {
            dVar8 = _dispatch_time(0,600000000);
            puVar3 = PTR___dispatch_main_q_00124240;
            local_500 = PTR___NSConcreteStackBlock_00124210;
            local_4f8 = 0xc2000000;
            local_4f4 = 0;
            local_4f0 = ___portViewDidAppear_block_invoke_3;
            local_4e8 = &___block_descriptor_40_e8_32s_e5_v8__0l;
            local_4e0 = (*(code *)PTR__objc_retain_00124190)(local_228);
            _dispatch_after(dVar8,puVar3,&local_500);
            (*(code *)PTR__objc_release_00124188)(puVar3);
            local_4e0 = 0;
          }
          IVar6 = objc_stub::enableCleanOcean(local_228);
          if ((IVar6 & 1) != 0) {
            dVar8 = _dispatch_time(0,800000000);
            puVar3 = PTR___dispatch_main_q_00124240;
            local_528 = PTR___NSConcreteStackBlock_00124210;
            local_520 = 0xc2000000;
            local_51c = 0;
            local_518 = ___portViewDidAppear_block_invoke_4;
            local_510 = &___block_descriptor_40_e8_32s_e5_v8__0l;
            local_508 = (*(code *)PTR__objc_retain_00124190)(local_228);
            _dispatch_after(dVar8,puVar3,&local_528);
            (*(code *)PTR__objc_release_00124188)(puVar3);
            local_508 = 0;
          }
          local_4c8 = 0;
        }
        uVar7 = _isAIFishURL(local_1c8);
        if ((uVar7 & 1) != 0) {
          lVar11 = _rewardBridgeFromController(local_1b0);
          local_539 = 0;
          if (lVar11 == 0) {
            local_9e8 = _forestBridgeFromController(local_1b0);
            local_538 = local_9e8;
          }
          else {
            local_9e8 = lVar11;
          }
          local_539 = lVar11 == 0;
          local_530 = (*(code *)PTR__objc_retain_00124190)(local_9e8);
          if ((local_539 & 1) != 0) {
            (*(code *)PTR__objc_release_00124188)(local_538);
          }
          (*(code *)PTR__objc_release_00124188)(lVar11);
          if ((local_530 != 0) &&
             (uVar7 = _objc_opt_respondsToSelector
                                (local_530,PTR_s__doFlushMessageQueue_url__0013f460),
             (uVar7 & 1) != 0)) {
            objc_stub::setAiFishBridge_(local_228,local_530);
            IVar6 = objc_stub::absoluteString(local_1c8);
            objc_stub::setAiFishH5Url_(local_228);
            (*(code *)PTR__objc_release_00124188)(IVar6);
          }
          IVar6 = objc_stub::enableAutoAIFish(local_228);
          if ((IVar6 & 1) != 0) {
            dVar8 = _dispatch_time(0,600000000);
            puVar3 = PTR___dispatch_main_q_00124240;
            local_568 = PTR___NSConcreteStackBlock_00124210;
            local_560 = 0xc2000000;
            local_55c = 0;
            local_558 = ___portViewDidAppear_block_invoke_5;
            local_550 = &___block_descriptor_40_e8_32s_e5_v8__0l;
            local_548 = (*(code *)PTR__objc_retain_00124190)(local_228);
            _dispatch_after(dVar8,puVar3,&local_568);
            (*(code *)PTR__objc_release_00124188)(puVar3);
            local_548 = 0;
          }
          local_530 = 0;
        }
        uVar7 = _isFarmURL(local_1c8);
        if ((uVar7 & 1) != 0) {
          lVar11 = _rewardBridgeFromController(local_1b0);
          local_579 = 0;
          if (lVar11 == 0) {
            local_a28 = _forestBridgeFromController(local_1b0);
            local_578 = local_a28;
          }
          else {
            local_a28 = lVar11;
          }
          local_579 = lVar11 == 0;
          local_570 = (*(code *)PTR__objc_retain_00124190)(local_a28);
          if ((local_579 & 1) != 0) {
            (*(code *)PTR__objc_release_00124188)(local_578);
          }
          (*(code *)PTR__objc_release_00124188)(lVar11);
          if ((local_570 != 0) &&
             (uVar7 = _objc_opt_respondsToSelector
                                (local_570,PTR_s__doFlushMessageQueue_url__0013f460),
             (uVar7 & 1) != 0)) {
            objc_stub::setFarmBridge_(local_228,local_570);
            IVar6 = objc_stub::absoluteString(local_1c8);
            objc_stub::setFarmH5Url_(local_228);
            (*(code *)PTR__objc_release_00124188)(IVar6);
          }
          IVar6 = objc_stub::enableAutoFarmTasks(local_228);
          if ((IVar6 & 1) != 0) {
            _NSLog(&cf__);
            objc_stub::recordStage_(local_228,&cf_Q_WeQQ_W_1__);
            dVar8 = _dispatch_time(0,800000000);
            puVar3 = PTR___dispatch_main_q_00124240;
            local_5a8 = PTR___NSConcreteStackBlock_00124210;
            local_5a0 = 0xc2000000;
            local_59c = 0;
            local_598 = ___portViewDidAppear_block_invoke_6;
            local_590 = &___block_descriptor_40_e8_32s_e5_v8__0l;
            local_588 = (*(code *)PTR__objc_retain_00124190)(local_228);
            _dispatch_after(dVar8,puVar3,&local_5a8);
            (*(code *)PTR__objc_release_00124188)(puVar3);
            local_588 = 0;
          }
          local_570 = 0;
        }
        bVar5 = AntForestManager::isManorURL_((ID)PTR_AntForestManager_001416e8,local_1c8);
        if (((bVar5 & 1) != 0) && (IVar6 = objc_stub::enableAutoManor(local_228), (IVar6 & 1) != 0))
        {
          lVar11 = _rewardBridgeFromController(local_1b0);
          local_5b9 = 0;
          if (lVar11 == 0) {
            local_a68 = _forestBridgeFromController(local_1b0);
            local_5b8 = local_a68;
          }
          else {
            local_a68 = lVar11;
          }
          local_5b9 = lVar11 == 0;
          local_5b0 = (*(code *)PTR__objc_retain_00124190)(local_a68);
          if ((local_5b9 & 1) != 0) {
            (*(code *)PTR__objc_release_00124188)(local_5b8);
          }
          (*(code *)PTR__objc_release_00124188)(lVar11);
          if ((local_5b0 != 0) &&
             (uVar7 = _objc_opt_respondsToSelector
                                (local_5b0,PTR_s__doFlushMessageQueue_url__0013f460),
             (uVar7 & 1) != 0)) {
            IVar6 = objc_stub::manorBridge(local_228);
            lVar11 = local_5b0;
            (*(code *)PTR__objc_release_00124188)();
            if (IVar6 - lVar11 != 0) {
              objc_stub::setManorBridge_(local_228,IVar6 - lVar11,local_5b0);
              IVar6 = objc_stub::absoluteString(local_1c8);
              objc_stub::setManorH5Url_(local_228);
              (*(code *)PTR__objc_release_00124188)(IVar6);
              objc_stub::recordStage_(local_228,&cf__VeQ_V_1__);
            }
          }
          dVar8 = _dispatch_time(0,500000000);
          puVar3 = PTR___dispatch_main_q_00124240;
          local_5e8 = PTR___NSConcreteStackBlock_00124210;
          local_5e0 = 0xc2000000;
          local_5dc = 0;
          local_5d8 = ___portViewDidAppear_block_invoke_7;
          local_5d0 = &___block_descriptor_40_e8_32s_e5_v8__0l;
          local_5c8 = (*(code *)PTR__objc_retain_00124190)(local_228);
          _dispatch_after(dVar8,puVar3,&local_5e8);
          (*(code *)PTR__objc_release_00124188)(puVar3);
          local_5c8 = 0;
          local_5b0 = 0;
        }
        local_5f0 = AntForestExtModules::moduleIdForURL_
                              ((ID)PTR_AntForestExtModules_001418a8,local_1c8);
        IVar6 = objc_stub::length(local_5f0);
        if (IVar6 != 0) {
          lVar11 = _rewardBridgeFromController(local_1b0);
          local_601 = 0;
          if (lVar11 == 0) {
            local_ac0 = _forestBridgeFromController(local_1b0);
            local_600 = local_ac0;
          }
          else {
            local_ac0 = lVar11;
          }
          local_601 = lVar11 == 0;
          local_5f8 = (*(code *)PTR__objc_retain_00124190)(local_ac0);
          if ((local_601 & 1) != 0) {
            (*(code *)PTR__objc_release_00124188)(local_600);
          }
          (*(code *)PTR__objc_release_00124188)(lVar11);
          if (local_5f8 != 0) {
            IVar9 = AntForestExtModules::shared((ID)PTR_AntForestExtModules_001418a8);
            IVar6 = local_5f8;
            IVar10 = objc_stub::absoluteString(local_1c8);
            AntForestExtModules::registerBridge_url_moduleId_(IVar9,IVar6,IVar10,local_5f0);
            (*(code *)PTR__objc_release_00124188)(IVar10);
            (*(code *)PTR__objc_release_00124188)(IVar9);
            dVar8 = _dispatch_time(0,1200000000);
            puVar3 = PTR___dispatch_main_q_00124240;
            local_630 = PTR___NSConcreteStackBlock_00124210;
            local_628 = 0xc2000000;
            local_624 = 0;
            local_620 = ___portViewDidAppear_block_invoke_8;
            local_618 = &___block_descriptor_40_e8_32s_e5_v8__0l;
            local_610 = (*(code *)PTR__objc_retain_00124190)(local_5f0);
            _dispatch_after(dVar8,puVar3,&local_630);
            (*(code *)PTR__objc_release_00124188)(puVar3);
            local_610 = 0;
          }
          local_5f8 = 0;
        }
        local_5f0 = 0;
        _addLogButton(local_1b0,local_27a & 1);
        local_260 = 0;
        local_21c = 0;
      }
      else {
        IVar6 = NSDate::date((ID)PTR__OBJC_CLASS___NSDate_00141768);
        NSDate::timeIntervalSince1970(IVar6);
        objc_stub::setLastPkInteractionTime_(local_228);
        (*(code *)PTR__objc_release_00124188)(IVar6);
        _addLogButton(local_1b0,0);
        local_21c = 1;
      }
    }
    else {
      IVar6 = objc_stub::enableAutoRain(local_228);
      if ((IVar6 & 1) != 0) {
        dVar8 = _dispatch_time(0,1000000000);
        puVar3 = PTR___dispatch_main_q_00124240;
        local_250 = PTR___NSConcreteStackBlock_00124210;
        local_248 = 0xc2000000;
        local_244 = 0;
        local_240 = ___portViewDidAppear_block_invoke_2;
        local_238 = &___block_descriptor_40_e8_32s_e5_v8__0l;
        local_230 = (*(code *)PTR__objc_retain_00124190)(local_1b0);
        _dispatch_after(dVar8,puVar3,&local_250);
        (*(code *)PTR__objc_release_00124188)(puVar3);
        local_230 = 0;
      }
      _addLogButton(local_1b0,0);
      local_21c = 1;
    }
    local_228 = 0;
  }
  local_1c8 = 0;
  local_1b0 = 0;
  if (*(long *)PTR____stack_chk_guard_00124230 - local_28 != 0) {
                    /* WARNING: Subroutine does not return */
    ___stack_chk_fail(*(long *)PTR____stack_chk_guard_00124230 - local_28);
  }
  return;
}

