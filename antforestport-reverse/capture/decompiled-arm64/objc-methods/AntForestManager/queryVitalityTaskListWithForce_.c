
/* WARNING: Function: _objc_retainAutoreleasedReturnValue replaced with injection:
   _objc_retain_fixup */
/* WARNING: Function: _objc_storeStrong replaced with injection: _objc_store_fixup */
/* WARNING: Restarted to delay deadcode elimination for space: stack */
/* Function Stack Size: 0x14 bytes */

void AntForestManager::queryVitalityTaskListWithForce_(ID param_1,SEL param_2,bool param_3)

{
  undefined1 uVar1;
  undefined *puVar2;
  bool bVar3;
  uint uVar4;
  undefined8 uVar5;
  ID IVar6;
  ID IVar7;
  ID IVar8;
  ID IVar9;
  long lVar10;
  undefined8 uVar11;
  double extraout_d0;
  double extraout_d0_00;
  double extraout_d0_01;
  ulong local_7c0;
  ulong local_7b8;
  ulong local_748;
  ulong local_740;
  ulong local_6a0;
  ulong local_698;
  ID local_580;
  ID local_528;
  ID local_510;
  ID local_4f8;
  ID local_4e0;
  ID local_4c8;
  ID local_3e8;
  undefined1 auStack_3d0 [8];
  long local_3c8;
  long *local_3c0;
  undefined8 local_390;
  long local_388;
  ID local_380;
  undefined1 auStack_378 [8];
  long local_370;
  long *local_368;
  ID local_338;
  ID local_330;
  ID local_328;
  ID local_320;
  ID local_318;
  undefined1 auStack_310 [8];
  long local_308;
  long *local_300;
  ID local_2d0;
  ID local_2c8;
  ID local_2b8;
  ID local_2b0;
  ID local_2a8;
  ID local_2a0;
  ID local_298;
  ID local_290;
  ID local_288;
  ID local_280;
  ID local_278;
  ID local_270;
  ID local_268;
  undefined8 local_260;
  undefined8 local_258;
  undefined8 local_250;
  undefined4 local_248;
  byte local_241;
  ID local_240;
  byte local_231;
  ID local_230;
  byte local_221;
  ID local_220;
  byte local_211;
  ID local_210;
  byte local_201;
  ID local_200;
  ID local_1f8;
  undefined1 local_1e9;
  ID local_1e8;
  byte local_1bb;
  byte local_1ba;
  byte local_1b9;
  SEL local_1b8;
  ID local_1b0;
  undefined1 auStack_1a8 [128];
  undefined1 auStack_128 [128];
  undefined1 auStack_a8 [128];
  long local_28;
  
  local_28 = *(long *)PTR____stack_chk_guard_00124230;
  local_1b9 = (byte)param_3;
  local_1b8 = param_2;
  local_1b0 = param_1;
  local_1ba = _isWithinTaskActiveHours();
  local_1bb = 0;
  _initDailyTaskCache();
  uVar5 = (*(code *)PTR__objc_retain_00124190)(local_1b0);
  _objc_sync_enter();
  IVar6 = objc_stub::containsObject_(_gDailyCompletedTasks,&cf_SIGN_TODAY);
  local_1bb = (byte)IVar6;
  _objc_sync_exit(uVar5);
  (*(code *)PTR__objc_release_00124188)(uVar5);
  if (((local_1ba & 1) == 0) && ((local_1bb & 1) != 0)) {
    IVar6 = NSDate::date((ID)PTR__OBJC_CLASS___NSDate_00141768);
    NSDate::timeIntervalSince1970(IVar6);
    (*(code *)PTR__objc_release_00124188)(IVar6);
    IVar6 = local_1b0;
    puVar2 = PTR__OBJC_CLASS___NSString_001416d0;
    if (1800.0 < extraout_d0 - _queryVitalityTaskListWithForce__sLastSilentLogTime) {
      _queryVitalityTaskListWithForce__sLastSilentLogTime = extraout_d0;
      uVar5 = _getTaskActiveStartTimeString();
      IVar7 = NSString::stringWithFormat_((ID)puVar2,&cf_VYRNe__0R__b8_ZPNRYNYg_);
      objc_stub::recordStage_(IVar6);
      (*(code *)PTR__objc_release_00124188)(IVar7);
      (*(code *)PTR__objc_release_00124188)(uVar5);
    }
  }
  else {
    IVar6 = NSDate::date((ID)PTR__OBJC_CLASS___NSDate_00141768);
    NSDate::timeIntervalSince1970(IVar6);
    (*(code *)PTR__objc_release_00124188)(IVar6);
    if (((local_1b9 & 1) != 0) ||
       (2.0 <= extraout_d0_00 - _queryVitalityTaskListWithForce__lastQueryVitalityTaskListTime)) {
      _queryVitalityTaskListWithForce__lastQueryVitalityTaskListTime = extraout_d0_00;
      objc_stub::probeAndRestoreBridges(local_1b0);
      IVar6 = objc_stub::rewardTaskBridge(local_1b0);
      local_1e9 = 0;
      bVar3 = false;
      uVar1 = IVar6 == 0;
      if ((bool)uVar1) {
        local_1e8 = objc_stub::jsBridge(local_1b0);
        bVar3 = local_1e8 != 0;
        local_1e9 = uVar1;
        (*(code *)PTR__objc_release_00124188)(local_1e8);
        uVar1 = local_1e9;
      }
      local_1e9 = uVar1;
      (*(code *)PTR__objc_release_00124188)(IVar6);
      if (bVar3) {
        IVar6 = objc_stub::jsBridge(local_1b0);
        objc_stub::setRewardTaskBridge_(local_1b0);
        (*(code *)PTR__objc_release_00124188)(IVar6);
      }
      local_1f8 = objc_stub::rewardTaskBridge(local_1b0);
      if (local_1f8 == 0) {
        IVar6 = objc_stub::jsBridge(local_1b0);
        local_201 = 0;
        local_211 = 0;
        local_221 = 0;
        local_231 = 0;
        local_241 = 0;
        if (IVar6 == 0) {
          local_4e0 = objc_stub::oceanBridge(local_1b0);
          local_201 = 1;
          local_200 = local_4e0;
          if (local_4e0 == 0) {
            local_4f8 = objc_stub::aiFishBridge(local_1b0);
            local_211 = 1;
            local_210 = local_4f8;
            if (local_4f8 == 0) {
              local_510 = objc_stub::farmBridge(local_1b0);
              local_221 = 1;
              local_220 = local_510;
              if (local_510 == 0) {
                local_528 = objc_stub::monopolyBridge(local_1b0);
                local_231 = 1;
                local_230 = local_528;
                if (local_528 == 0) {
                  local_528 = objc_stub::lotteryBridge(local_1b0);
                  local_241 = 1;
                  local_240 = local_528;
                }
                local_510 = local_528;
              }
              local_4f8 = local_510;
            }
            local_4e0 = local_4f8;
          }
          local_4c8 = local_4e0;
        }
        else {
          local_4c8 = IVar6;
        }
        local_1f8 = local_4c8;
        if ((local_241 & 1) != 0) {
          (*(code *)PTR__objc_release_00124188)(local_240);
        }
        if ((local_231 & 1) != 0) {
          (*(code *)PTR__objc_release_00124188)(local_230);
        }
        if ((local_221 & 1) != 0) {
          (*(code *)PTR__objc_release_00124188)(local_220);
        }
        if ((local_211 & 1) != 0) {
          (*(code *)PTR__objc_release_00124188)(local_210);
        }
        if ((local_201 & 1) != 0) {
          (*(code *)PTR__objc_release_00124188)(local_200);
        }
        (*(code *)PTR__objc_release_00124188)(IVar6);
      }
      IVar6 = objc_stub::enableAutoRewardTasks(local_1b0);
      if (((IVar6 & 1) == 0) || (local_1f8 == 0)) {
        IVar6 = objc_stub::enableAutoRewardTasks(local_1b0);
        if ((IVar6 & 1) != 0) {
          objc_stub::recordStage_(local_1b0,&::cf_e);
        }
        local_248 = 1;
      }
      else {
        _initDailyTaskCache();
        puVar2 = PTR__OBJC_CLASS___NSString_001416d0;
        IVar6 = NSDate::date((ID)PTR__OBJC_CLASS___NSDate_00141768);
        NSDate::timeIntervalSince1970(IVar6);
        NSString::stringWithFormat_((ID)puVar2,&cf__ld);
        (*(code *)PTR__objc_release_00124188)(IVar6);
        getNumberRandom_((ID)PTR_AntForestManager_001416e8,0xf);
        local_260 = (*(code *)PTR__objc_retain_00124190)
                              (&cf_https___render_alipay_com_p_yuyan_180020010001247580_home_html);
        IVar6 = objc_stub::jsBridge(local_1b0);
        if (IVar6 == 0) {
          local_580 = local_1f8;
        }
        else {
          local_580 = IVar6;
        }
        local_268 = (*(code *)PTR__objc_retain_00124190)(local_580);
        (*(code *)PTR__objc_release_00124188)(IVar6);
        local_270 = (*(code *)PTR__objc_retain_00124190)(local_260);
        local_278 = objc_stub::effectiveUrlForBridge_(local_1b0,local_268);
        local_280 = objc_stub::lowercaseString(local_278);
        IVar6 = objc_stub::length(local_278);
        if (((((IVar6 != 0) &&
              (IVar6 = objc_stub::containsString_(local_280,&cf_home_html), (IVar6 & 1) != 0)) &&
             (IVar6 = objc_stub::containsString_(local_280,&cf_pvphome), (IVar6 & 1) == 0)) &&
            ((IVar6 = objc_stub::containsString_(local_280,&cf_pk), (IVar6 & 1) == 0 &&
             (IVar6 = objc_stub::containsString_(local_280,&cf_challenge), (IVar6 & 1) == 0)))) &&
           (IVar6 = objc_stub::containsString_(local_278,&cf_180020010001293606), (IVar6 & 1) == 0))
        {
          local_270 = local_278;
        }
        local_288 = objc_stub::effectiveUrlForBridge_(local_1b0,local_1f8);
        local_290 = objc_stub::lowercaseString(local_288);
        local_298 = (*(code *)PTR__objc_retain_00124190)(local_260);
        IVar6 = objc_stub::length(local_288);
        if (((IVar6 != 0) &&
            (IVar6 = objc_stub::containsString_(local_290,&cf_home_html), (IVar6 & 1) != 0)) &&
           ((IVar6 = objc_stub::containsString_(local_290,&cf_pvphome), (IVar6 & 1) == 0 &&
            (((IVar6 = objc_stub::containsString_(local_290,&cf_pk), (IVar6 & 1) == 0 &&
              (IVar6 = objc_stub::containsString_(local_290,&cf_challenge), (IVar6 & 1) == 0)) &&
             (IVar6 = objc_stub::containsString_(local_288,&cf_180020010001293606), (IVar6 & 1) == 0
             )))))) {
          local_298 = local_288;
        }
        local_2a0 = NSString::stringWithFormat_
                              ((ID)PTR__OBJC_CLASS___NSString_001416d0,
                               &
                               cf____handlerName___rpc___data____operationType___alipay_antforest_forest_h5_queryTaskList___showError__false__showLoading__false__requestData_____version___20250821___fromAct___home_task_list___source___ANTFOREST_____appName___antforest___getResponse__true___callbackId___rpc_______htl___
                              );
        objc_stub::safeFlushBridge_message_url_(local_1b0,local_268,local_2a0,local_270);
        if ((local_1f8 != 0) && (local_1f8 != local_268)) {
          objc_stub::safeFlushBridge_message_url_(local_1b0,local_1f8,local_2a0,local_298);
        }
        puVar2 = PTR__OBJC_CLASS___NSString_001416d0;
        IVar6 = getNumberRandom_((ID)PTR_AntForestManager_001416e8,0xf);
        local_2a8 = NSString::stringWithFormat_
                              ((ID)puVar2,
                               &
                               cf____handlerName___rpc___data____operationType___alipay_antforest_forest_h5_queryTaskList___showError__false__showLoading__false__requestData_____version___20250821___fromAct___home_sign_task_list___source___ANTFOREST_____appName___antforest___getResponse__true___callbackId___rpc_______hst___
                              );
        (*(code *)PTR__objc_release_00124188)(IVar6);
        objc_stub::safeFlushBridge_message_url_(local_1b0,local_268,local_2a8,local_270);
        if ((local_1f8 != 0) && (local_1f8 != local_268)) {
          objc_stub::safeFlushBridge_message_url_(local_1b0,local_1f8,local_2a8,local_298);
        }
        puVar2 = PTR__OBJC_CLASS___NSString_001416d0;
        IVar6 = getNumberRandom_((ID)PTR_AntForestManager_001416e8,0xf);
        local_2b0 = NSString::stringWithFormat_
                              ((ID)puVar2,
                               &
                               cf____handlerName___rpc___data____operationType___alipay_antforest_forest_h5_queryCommonSign___showError__false__showLoading__false__requestData_____bizType___ANTFOREST_ENERGY_TASK_SIGN___withEntity__true____appName___antforest___getResponse__true___callbackId___rpc_______cs___
                              );
        (*(code *)PTR__objc_release_00124188)(IVar6);
        objc_stub::safeFlushBridge_message_url_(local_1b0,local_268,local_2b0,local_270);
        if ((local_1f8 != 0) && (local_1f8 != local_268)) {
          objc_stub::safeFlushBridge_message_url_(local_1b0,local_1f8,local_2b0,local_298);
        }
        if ((local_1bb & 1) == 0) {
          objc_stub::signVitalityTask_sceneCode_(local_1b0,&cf___,&cf_ANTFOREST_ENERGY_TASK_SIGN);
        }
        puVar2 = PTR__OBJC_CLASS___NSString_001416d0;
        if ((local_1ba & 1) != 0) {
          IVar6 = getNumberRandom_((ID)PTR_AntForestManager_001416e8,0xf);
          local_2b8 = NSString::stringWithFormat_
                                ((ID)puVar2,
                                 &
                                 cf____handlerName___rpc___data____operationType___com_alipay_antieptask_listTaskopengreen___showError__false__showLoading__false__headers____source___chInfo_ch_appcenter__chsub_9patch___ags_source___chInfo_ch_appcenter__chsub_9patch____requestData_____sceneCode___ANTFOREST_VITALITY_TASK___source___ANTFOREST___requestType___RPC_____getResponse__true___callbackId___rpc_________
                                );
          (*(code *)PTR__objc_release_00124188)(IVar6);
          objc_stub::safeFlushBridge_message_url_(local_1b0,local_1f8,local_2b8,local_298);
          if ((local_268 != 0) && (local_268 != local_1f8)) {
            objc_stub::safeFlushBridge_message_url_(local_1b0,local_268,local_2b8,local_270);
          }
          IVar6 = NSDate::date((ID)PTR__OBJC_CLASS___NSDate_00141768);
          NSDate::timeIntervalSince1970(IVar6);
          (*(code *)PTR__objc_release_00124188)(IVar6);
          if (120.0 < extraout_d0_01 - _queryVitalityTaskListWithForce__sLastExtraSceneQuery) {
            _queryVitalityTaskListWithForce__sLastExtraSceneQuery = extraout_d0_01;
            local_2c8 = (*(code *)PTR__objc_retain_00124190)
                                  (&PTR__OBJC_CLASS___NSConstantArray_001393b8);
            _memset(auStack_310,0,0x40);
            IVar6 = (*(code *)PTR__objc_retain_00124190)(local_2c8);
            local_698 = objc_stub::countByEnumeratingWithState_objects_count_
                                  (IVar6,auStack_310,auStack_a8,0x10);
            if (local_698 != 0) {
              lVar10 = *local_300;
              local_6a0 = 0;
              do {
                do {
                  if (*local_300 - lVar10 != 0) {
                    _objc_enumerationMutation(*local_300 - lVar10,IVar6);
                  }
                  local_2d0 = *(ID *)(local_308 + local_6a0 * 8);
                  local_318 = objc_stub::firstObject(local_2d0);
                  local_320 = objc_stub::lastObject(local_2d0);
                  IVar7 = objc_stub::length(local_318);
                  if (IVar7 == 0) {
LAB_0005e790:
                    local_248 = 3;
                  }
                  else {
                    IVar7 = objc_stub::length(local_320);
                    puVar2 = PTR__OBJC_CLASS___NSString_001416d0;
                    if (IVar7 == 0) goto LAB_0005e790;
                    IVar7 = getNumberRandom_((ID)PTR_AntForestManager_001416e8,0xf);
                    local_328 = NSString::stringWithFormat_
                                          ((ID)puVar2,
                                           &
                                           cf____handlerName___rpc___data____operationType___com_alipay_antieptask_listTaskopengreen___showError__false__showLoading__false__headers____source___chInfo_ch_appcenter__chsub_9patch___ags_source___chInfo_ch_appcenter__chsub_9patch____requestData_____sceneCode________source________requestType___RPC_____getResponse__true___callbackId___rpc_______x___
                                          );
                    (*(code *)PTR__objc_release_00124188)(IVar7);
                    objc_stub::safeFlushBridge_message_url_(local_1b0,local_1f8,local_328,local_298)
                    ;
                    local_328 = 0;
                    local_248 = 0;
                  }
                  local_320 = 0;
                  local_318 = 0;
                  local_6a0 = local_6a0 + 1;
                } while (local_6a0 < local_698);
                local_698 = objc_stub::countByEnumeratingWithState_objects_count_
                                      (IVar6,auStack_310,auStack_a8,0x10);
                local_6a0 = 0;
              } while (local_698 != 0);
            }
            (*(code *)PTR__objc_release_00124188)(IVar6);
            local_330 = NSMutableSet::set((ID)PTR__OBJC_CLASS___NSMutableSet_001418d8);
            _memset(auStack_378,0,0x40);
            IVar6 = (*(code *)PTR__objc_retain_00124190)(local_2c8);
            local_740 = objc_stub::countByEnumeratingWithState_objects_count_
                                  (IVar6,auStack_378,auStack_128,0x10);
            if (local_740 != 0) {
              lVar10 = *local_368;
              local_748 = 0;
              do {
                do {
                  if (*local_368 - lVar10 != 0) {
                    _objc_enumerationMutation(*local_368 - lVar10,IVar6);
                  }
                  IVar7 = local_330;
                  local_338 = *(ID *)(local_370 + local_748 * 8);
                  IVar8 = objc_stub::firstObject(local_338);
                  objc_stub::addObject_(IVar7);
                  (*(code *)PTR__objc_release_00124188)(IVar8);
                  local_748 = local_748 + 1;
                } while (local_748 < local_740);
                local_740 = objc_stub::countByEnumeratingWithState_objects_count_
                                      (IVar6,auStack_378,auStack_128,0x10);
                local_748 = 0;
              } while (local_740 != 0);
            }
            (*(code *)PTR__objc_release_00124188)(IVar6);
            IVar6 = NSUserDefaults::standardUserDefaults
                              ((ID)PTR__OBJC_CLASS___NSUserDefaults_001416c8);
            local_380 = NSUserDefaults::arrayForKey_(IVar6,&cf_afpLearnedSceneCodes);
            (*(code *)PTR__objc_release_00124188)(IVar6);
            local_388 = 0;
            _memset(auStack_3d0,0,0x40);
            IVar6 = (*(code *)PTR__objc_retain_00124190)(local_380);
            local_7b8 = objc_stub::countByEnumeratingWithState_objects_count_
                                  (IVar6,auStack_3d0,auStack_1a8,0x10);
            if (local_7b8 != 0) {
              lVar10 = *local_3c0;
              local_7c0 = 0;
              do {
                do {
                  if (*local_3c0 - lVar10 != 0) {
                    _objc_enumerationMutation(*local_3c0 - lVar10,IVar6);
                  }
                  uVar11 = *(undefined8 *)(local_3c8 + local_7c0 * 8);
                  local_390 = uVar11;
                  uVar5 = _objc_opt_class(PTR__OBJC_CLASS___NSString_001416d0);
                  uVar4 = _objc_opt_isKindOfClass(uVar11,uVar5);
                  if ((uVar4 & 1) != 0) {
                    IVar7 = (*(code *)PTR__objc_retain_00124190)(local_390);
                    IVar8 = objc_stub::length(IVar7);
                    if (3 < IVar8) {
                      IVar8 = objc_stub::containsObject_(local_330,IVar7);
                      puVar2 = PTR__OBJC_CLASS___NSString_001416d0;
                      if ((IVar8 & 1) == 0) {
                        IVar8 = getNumberRandom_((ID)PTR_AntForestManager_001416e8,0xf);
                        IVar9 = NSString::stringWithFormat_
                                          ((ID)puVar2,
                                           &
                                           cf____handlerName___rpc___data____operationType___com_alipay_antieptask_listTaskopengreen___showError__false__showLoading__false__headers____source___chInfo_ch_appcenter__chsub_9patch___ags_source___chInfo_ch_appcenter__chsub_9patch____requestData_____sceneCode________source___chInfo_ch_appcenter__chsub_9patch___requestType___RPC_____getResponse__true___callbackId___rpc_______l___
                                          );
                        (*(code *)PTR__objc_release_00124188)(IVar8);
                        objc_stub::safeFlushBridge_message_url_(local_1b0,local_1f8,IVar9,local_298)
                        ;
                        objc_stub::addObject_(local_330,IVar7);
                        local_388 = local_388 + 1;
                        local_248 = 0;
                        goto LAB_0005ee30;
                      }
                    }
                    local_248 = 7;
                  }
LAB_0005ee30:
                  local_7c0 = local_7c0 + 1;
                } while (local_7c0 < local_7b8);
                local_7b8 = objc_stub::countByEnumeratingWithState_objects_count_
                                      (IVar6,auStack_3d0,auStack_1a8,0x10);
                local_7c0 = 0;
              } while (local_7b8 != 0);
            }
            (*(code *)PTR__objc_release_00124188)(IVar6);
            IVar6 = local_1b0;
            puVar2 = PTR__OBJC_CLASS___NSString_001416d0;
            objc_stub::count(local_2c8);
            bVar3 = local_388 != 0;
            if (bVar3) {
              local_3e8 = NSString::stringWithFormat_
                                    ((ID)PTR__OBJC_CLASS___NSString_001416d0,&cf__Tf_);
            }
            IVar7 = NSString::stringWithFormat_((ID)puVar2,&cf_NR);
            objc_stub::recordStage_(IVar6);
            (*(code *)PTR__objc_release_00124188)(IVar7);
            if (bVar3) {
              (*(code *)PTR__objc_release_00124188)(local_3e8);
            }
            local_380 = 0;
            local_330 = 0;
            local_2c8 = 0;
          }
          objc_stub::runExtraModuleQueries(local_1b0);
          local_2b8 = 0;
        }
        local_2b0 = 0;
        local_2a8 = 0;
        local_2a0 = 0;
        local_298 = 0;
        local_290 = 0;
        local_288 = 0;
        local_280 = 0;
        local_278 = 0;
        local_270 = 0;
        local_268 = 0;
        local_260 = 0;
        local_258 = 0;
        local_250 = 0;
        local_248 = 0;
      }
      local_1f8 = 0;
    }
  }
  if (*(long *)PTR____stack_chk_guard_00124230 - local_28 != 0) {
                    /* WARNING: Subroutine does not return */
    ___stack_chk_fail(*(long *)PTR____stack_chk_guard_00124230 - local_28);
  }
  return;
}

