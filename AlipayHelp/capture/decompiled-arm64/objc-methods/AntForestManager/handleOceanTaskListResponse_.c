
/* WARNING: Function: _objc_storeStrong replaced with injection: _objc_store_fixup */
/* WARNING: Function: _objc_retainAutoreleasedReturnValue replaced with injection:
   _objc_retain_fixup */
/* WARNING: Function: _objc_retainAutoreleaseReturnValue replaced with injection: _objc_retain_fixup
    */
/* Function Stack Size: 0x18 bytes */

void AntForestManager::handleOceanTaskListResponse_(ID param_1,SEL param_2,ID param_3)

{
  undefined *puVar1;
  ulong uVar2;
  bool bVar3;
  uint uVar4;
  undefined8 uVar5;
  ID IVar6;
  ID IVar7;
  cfstringStruct *pcVar8;
  ID IVar9;
  ID IVar10;
  ID IVar11;
  dispatch_time_t dVar12;
  byte bVar13;
  long lVar14;
  long lVar15;
  ulong local_c30;
  ulong local_c28;
  ulong local_bb0;
  ulong local_ba8;
  cfstringStruct *local_ad0;
  cfstringStruct *local_ab8;
  ID local_990;
  uint local_920;
  uint local_914;
  byte local_908;
  ID local_880;
  cfstringStruct *local_868;
  cfstringStruct *local_850;
  cfstringStruct *local_838;
  ID local_820;
  ID local_808;
  cfstringStruct *local_780;
  cfstringStruct *local_750;
  cfstringStruct *local_720;
  cfstringStruct *local_6f0;
  ID local_658;
  uint local_5e4;
  undefined *local_5b0;
  undefined4 local_5a8;
  undefined4 local_5a4;
  code *local_5a0;
  undefined *local_598;
  undefined8 local_590;
  ID local_588;
  undefined1 auStack_580 [8];
  long local_578;
  long *local_570;
  ID local_540;
  byte local_531;
  ID local_530;
  undefined1 auStack_528 [8];
  long local_520;
  long *local_518;
  ID local_4e8;
  ID local_4e0;
  byte local_4d2;
  byte local_4d1;
  cfstringStruct *local_4d0;
  undefined8 local_4c8;
  long local_4c0;
  undefined1 local_4b1;
  ID local_4b0;
  ID local_4a8;
  ID local_4a0;
  ID local_498;
  ID local_490;
  byte local_481;
  ID local_480;
  ID local_478;
  byte local_46a;
  byte local_469;
  ID local_468;
  byte local_459;
  ID local_458;
  byte local_449;
  ID local_448;
  byte local_439;
  ID local_438;
  byte local_429;
  ID local_428;
  undefined8 local_420;
  ID local_418;
  byte local_409;
  cfstringStruct *local_408;
  undefined8 local_400;
  byte local_3f1;
  ID local_3f0;
  undefined8 local_3e8;
  ID local_3e0;
  ID local_3d8;
  ID local_3d0;
  ID local_3c8;
  byte local_3b9;
  cfstringStruct *local_3b8;
  ID local_3b0;
  byte local_3a1;
  cfstringStruct *local_3a0;
  ID local_398;
  byte local_389;
  cfstringStruct *local_388;
  undefined8 local_380;
  byte local_371;
  cfstringStruct *local_370;
  ID local_368;
  ID local_360;
  ulong local_358;
  ID local_350;
  byte local_341;
  ID local_340;
  ID local_338;
  byte local_329;
  ID local_328;
  ID local_320;
  int local_304;
  ID local_300;
  SEL local_2f8;
  ID local_2f0;
  undefined1 auStack_2e8 [128];
  undefined1 auStack_268 [128];
  cfstringStruct *local_1e8;
  cfstringStruct *local_1e0;
  cfstringStruct *local_1d8;
  cfstringStruct *local_1d0;
  cfstringStruct *local_1c8;
  cfstringStruct *local_1c0;
  cfstringStruct *local_1b8;
  cfstringStruct *local_1b0;
  ID local_1a8;
  undefined8 local_1a0;
  undefined8 local_198;
  cfstringStruct *local_190;
  cfstringStruct *local_188;
  ID local_180;
  cfstringStruct *local_178;
  cfstringStruct *local_170;
  cfstringStruct *local_168;
  cfstringStruct *local_160;
  cfstringStruct *local_158;
  cfstringStruct *local_150;
  ID local_148;
  undefined8 local_140;
  undefined8 local_138;
  ID local_130;
  cfstringStruct *local_128;
  cfstringStruct *local_120;
  cfstringStruct *local_118;
  cfstringStruct *local_110;
  cfstringStruct *local_108;
  cfstringStruct *local_100;
  cfstringStruct *local_f8;
  cfstringStruct *local_f0;
  cfstringStruct *local_e8;
  cfstringStruct *local_e0;
  ID local_d8;
  undefined8 local_d0;
  undefined8 local_c8;
  cfstringStruct *local_c0;
  cfstringStruct *local_b8;
  ID local_b0;
  undefined8 local_a8;
  ID local_a0;
  cfstringStruct *local_98;
  cfstringStruct *local_90;
  cfstringStruct *local_88;
  cfstringStruct *local_80;
  cfstringStruct *local_78;
  cfstringStruct *local_70;
  cfstringStruct *local_68;
  cfstringStruct *local_60;
  ID local_58;
  undefined8 local_50;
  undefined8 local_48;
  cfstringStruct *local_40;
  cfstringStruct *local_38;
  ID local_30;
  long local_28;
  
  local_28 = *(long *)PTR____stack_chk_guard_00124230;
  local_300 = param_3;
  local_2f8 = param_2;
  local_2f0 = param_1;
  uVar5 = _objc_opt_class(PTR__OBJC_CLASS___NSDictionary_00141748);
  uVar4 = _objc_opt_isKindOfClass(param_3,uVar5);
  if ((uVar4 & 1) == 0) {
    local_304 = 1;
  }
  else {
    _initDailyTaskCache();
    local_320 = (*(code *)PTR__objc_retain_00124190)(local_300);
    local_329 = 0;
    IVar6 = objc_stub::objectForKeyedSubscript_(local_320,&cf_resData);
    local_5e4 = 0;
    if (IVar6 != 0) {
      IVar7 = objc_stub::objectForKeyedSubscript_(local_320,&cf_resData);
      local_329 = 1;
      local_328 = IVar7;
      uVar5 = _objc_opt_class(PTR__OBJC_CLASS___NSDictionary_00141748);
      local_5e4 = _objc_opt_isKindOfClass(IVar7,uVar5);
    }
    if ((local_329 & 1) != 0) {
      (*(code *)PTR__objc_release_00124188)(local_328);
    }
    (*(code *)PTR__objc_release_00124188)(IVar6);
    if ((local_5e4 & 1) != 0) {
      IVar7 = objc_stub::objectForKeyedSubscript_(local_320,&cf_resData);
      IVar6 = local_320;
      local_320 = IVar7;
      (*(code *)PTR__objc_release_00124188)(IVar6);
    }
    local_341 = 0;
    IVar6 = objc_stub::objectForKeyedSubscript_(local_320,&cf_antOceanTaskVOList);
    uVar5 = _objc_opt_class(PTR__OBJC_CLASS___NSArray_001416f8);
    uVar4 = _objc_opt_isKindOfClass(IVar6,uVar5);
    if ((uVar4 & 1) == 0) {
      local_658 = 0;
    }
    else {
      local_658 = objc_stub::objectForKeyedSubscript_(local_320,&cf_antOceanTaskVOList);
      local_341 = 1;
      local_340 = local_658;
    }
    local_338 = (*(code *)PTR__objc_retain_00124190)(local_658);
    if ((local_341 & 1) != 0) {
      (*(code *)PTR__objc_release_00124188)(local_340);
    }
    (*(code *)PTR__objc_release_00124188)(IVar6);
    IVar7 = objc_stub::count(local_338);
    IVar6 = local_2f0;
    puVar1 = PTR__OBJC_CLASS___NSString_001416d0;
    if (IVar7 == 0) {
      local_304 = 1;
    }
    else {
      objc_stub::count(local_338);
      IVar7 = NSString::stringWithFormat_((ID)puVar1,&cf__yGYwmmcKm0R);
      objc_stub::recordStage_(IVar6);
      (*(code *)PTR__objc_release_00124188)(IVar7);
      local_350 = NSMutableArray::array((ID)PTR__OBJC_CLASS___NSMutableArray_00141730);
      local_358 = 0;
      while( true ) {
        uVar2 = local_358;
        IVar6 = objc_stub::count(local_338);
        if (IVar6 <= uVar2) break;
        IVar6 = objc_stub::objectAtIndexedSubscript_(local_338,local_358);
        local_360 = IVar6;
        uVar5 = _objc_opt_class(PTR__OBJC_CLASS___NSDictionary_00141748);
        uVar4 = _objc_opt_isKindOfClass(IVar6,uVar5);
        if ((uVar4 & 1) == 0) {
          local_304 = 5;
        }
        else {
          local_371 = 0;
          IVar6 = objc_stub::objectForKeyedSubscript_(local_360,&cf_taskType);
          uVar5 = _objc_opt_class(PTR__OBJC_CLASS___NSString_001416d0);
          uVar4 = _objc_opt_isKindOfClass(IVar6,uVar5);
          if ((uVar4 & 1) == 0) {
            local_6f0 = &cf___;
          }
          else {
            local_6f0 = (cfstringStruct *)
                        objc_stub::objectForKeyedSubscript_(local_360,&cf_taskType);
            local_371 = 1;
            local_370 = local_6f0;
          }
          local_368 = (*(code *)PTR__objc_retain_00124190)(local_6f0);
          if ((local_371 & 1) != 0) {
            (*(code *)PTR__objc_release_00124188)(local_370);
          }
          (*(code *)PTR__objc_release_00124188)(IVar6);
          local_389 = 0;
          IVar6 = objc_stub::objectForKeyedSubscript_(local_360,&cf_sceneCode);
          uVar5 = _objc_opt_class(PTR__OBJC_CLASS___NSString_001416d0);
          uVar4 = _objc_opt_isKindOfClass(IVar6,uVar5);
          if ((uVar4 & 1) == 0) {
            local_720 = &cf_ANTOCEAN_TASK;
          }
          else {
            local_720 = (cfstringStruct *)
                        objc_stub::objectForKeyedSubscript_(local_360,&cf_sceneCode);
            local_389 = 1;
            local_388 = local_720;
          }
          local_380 = (*(code *)PTR__objc_retain_00124190)(local_720);
          if ((local_389 & 1) != 0) {
            (*(code *)PTR__objc_release_00124188)(local_388);
          }
          (*(code *)PTR__objc_release_00124188)(IVar6);
          local_3a1 = 0;
          IVar6 = objc_stub::objectForKeyedSubscript_(local_360,&cf_taskStatus);
          uVar5 = _objc_opt_class(PTR__OBJC_CLASS___NSString_001416d0);
          uVar4 = _objc_opt_isKindOfClass(IVar6,uVar5);
          if ((uVar4 & 1) == 0) {
            local_750 = &cf___;
          }
          else {
            local_750 = (cfstringStruct *)
                        objc_stub::objectForKeyedSubscript_(local_360,&cf_taskStatus);
            local_3a1 = 1;
            local_3a0 = local_750;
          }
          local_398 = (*(code *)PTR__objc_retain_00124190)(local_750);
          if ((local_3a1 & 1) != 0) {
            (*(code *)PTR__objc_release_00124188)(local_3a0);
          }
          (*(code *)PTR__objc_release_00124188)(IVar6);
          local_3b9 = 0;
          IVar6 = objc_stub::objectForKeyedSubscript_(local_360,&cf_awardType);
          uVar5 = _objc_opt_class(PTR__OBJC_CLASS___NSString_001416d0);
          uVar4 = _objc_opt_isKindOfClass(IVar6,uVar5);
          if ((uVar4 & 1) == 0) {
            local_780 = &cf___;
          }
          else {
            local_780 = (cfstringStruct *)
                        objc_stub::objectForKeyedSubscript_(local_360,&cf_awardType);
            local_3b9 = 1;
            local_3b8 = local_780;
          }
          local_3b0 = (*(code *)PTR__objc_retain_00124190)(local_780);
          if ((local_3b9 & 1) != 0) {
            (*(code *)PTR__objc_release_00124188)(local_3b8);
          }
          (*(code *)PTR__objc_release_00124188)(IVar6);
          puVar1 = PTR__OBJC_CLASS___NSString_001416d0;
          IVar6 = objc_stub::objectForKeyedSubscript_(local_360,&cf_awardCount);
          local_3c8 = NSString::stringWithFormat_((ID)puVar1,&cf___);
          (*(code *)PTR__objc_release_00124188)(IVar6);
          local_3d0 = 0;
          IVar6 = objc_stub::objectForKeyedSubscript_(local_360,&cf_bizInfo);
          local_3d8 = IVar6;
          uVar5 = _objc_opt_class(PTR__OBJC_CLASS___NSDictionary_00141748);
          uVar4 = _objc_opt_isKindOfClass(IVar6,uVar5);
          IVar6 = local_3d8;
          if ((uVar4 & 1) == 0) {
            uVar5 = _objc_opt_class(PTR__OBJC_CLASS___NSString_001416d0);
            uVar4 = _objc_opt_isKindOfClass(IVar6,uVar5);
            if ((uVar4 & 1) != 0) {
              local_3e0 = objc_stub::dataUsingEncoding_(local_3d8,4);
              if (local_3e0 != 0) {
                IVar7 = NSJSONSerialization::JSONObjectWithData_options_error_
                                  ((ID)PTR__OBJC_CLASS___NSJSONSerialization_001418c8,local_3e0,0,0)
                ;
                IVar6 = local_3d0;
                local_3d0 = IVar7;
                (*(code *)PTR__objc_release_00124188)(IVar6);
              }
              local_3e0 = 0;
            }
          }
          else {
            local_3d0 = local_3d8;
          }
          IVar6 = objc_stub::objectForKeyedSubscript_(local_3d0,&cf_taskTitle);
          local_3f1 = 0;
          if (IVar6 == 0) {
            local_3f0 = objc_stub::objectForKeyedSubscript_(local_3d0,&cf_title);
            local_3f1 = 1;
            if (local_3f0 == 0) {
              local_820 = local_368;
            }
            else {
              local_820 = local_3f0;
            }
            local_808 = local_820;
          }
          else {
            local_808 = IVar6;
          }
          local_3e8 = (*(code *)PTR__objc_retain_00124190)(local_808);
          if ((local_3f1 & 1) != 0) {
            (*(code *)PTR__objc_release_00124188)(local_3f0);
          }
          (*(code *)PTR__objc_release_00124188)(IVar6);
          pcVar8 = (cfstringStruct *)objc_stub::objectForKeyedSubscript_(local_3d0,&cf_taskDesc);
          local_409 = 0;
          if (pcVar8 == (cfstringStruct *)0x0) {
            local_408 = (cfstringStruct *)objc_stub::objectForKeyedSubscript_(local_3d0,&cf_desc);
            local_409 = 1;
            if (local_408 == (cfstringStruct *)0x0) {
              local_850 = &cf___;
            }
            else {
              local_850 = local_408;
            }
            local_838 = local_850;
          }
          else {
            local_838 = pcVar8;
          }
          local_400 = (*(code *)PTR__objc_retain_00124190)(local_838);
          if ((local_409 & 1) != 0) {
            (*(code *)PTR__objc_release_00124188)(local_408);
          }
          (*(code *)PTR__objc_release_00124188)(pcVar8);
          pcVar8 = (cfstringStruct *)objc_stub::objectForKeyedSubscript_(local_3d0,&cf_taskJumpBtn);
          if (pcVar8 == (cfstringStruct *)0x0) {
            local_868 = &cf___;
          }
          else {
            local_868 = pcVar8;
          }
          local_418 = (*(code *)PTR__objc_retain_00124190)(local_868);
          (*(code *)PTR__objc_release_00124188)(pcVar8);
          local_429 = 0;
          local_439 = 0;
          IVar6 = objc_stub::isEqualToString_(local_3b0,&cf_RIGHTS);
          if ((IVar6 & 1) == 0) {
            local_880 = NSString::stringWithFormat_
                                  ((ID)PTR__OBJC_CLASS___NSString_001416d0,&cf___x__);
            local_439 = 1;
            local_438 = local_880;
          }
          else {
            local_880 = NSString::stringWithFormat_
                                  ((ID)PTR__OBJC_CLASS___NSString_001416d0,&cf_bVxGrx);
            local_429 = 1;
            local_428 = local_880;
          }
          local_420 = (*(code *)PTR__objc_retain_00124190)(local_880);
          if ((local_439 & 1) != 0) {
            (*(code *)PTR__objc_release_00124188)(local_438);
          }
          if ((local_429 & 1) != 0) {
            (*(code *)PTR__objc_release_00124188)(local_428);
          }
          IVar6 = local_2f0;
          puVar1 = PTR__OBJC_CLASS___NSString_001416d0;
          objc_stub::count(local_338);
          IVar7 = NSString::stringWithFormat_((ID)puVar1,&cf__);
          objc_stub::recordProbeLog_(IVar6);
          (*(code *)PTR__objc_release_00124188)(IVar7);
          IVar6 = objc_stub::enableAutoOceanTasks(local_2f0);
          if ((IVar6 & 1) == 0) {
            local_304 = 5;
          }
          else {
            local_449 = 0;
            local_459 = 0;
            IVar6 = objc_stub::oceanBridge(local_2f0);
            bVar3 = true;
            if (IVar6 != 0) {
              IVar7 = objc_stub::oceanBridge(local_2f0);
              local_449 = 1;
              local_448 = IVar7;
              local_458 = objc_stub::jsBridge(local_2f0);
              local_459 = 1;
              bVar3 = IVar7 == local_458;
            }
            if ((local_459 & 1) != 0) {
              (*(code *)PTR__objc_release_00124188)(local_458);
            }
            if ((local_449 & 1) != 0) {
              (*(code *)PTR__objc_release_00124188)(local_448);
            }
            (*(code *)PTR__objc_release_00124188)(IVar6);
            if (bVar3) {
              local_304 = 5;
            }
            else {
              local_468 = NSString::stringWithFormat_
                                    ((ID)PTR__OBJC_CLASS___NSString_001416d0,&cf______);
              uVar4 = _isMultiStageIncompleteTask(local_3e8,0);
              local_908 = 1;
              if ((uVar4 & 1) == 0) {
                local_908 = _isMultiStageTaskFromDict(local_360,0,local_3d0);
              }
              local_469 = local_908 & 1;
              IVar6 = objc_stub::isEqualToString_(local_398,&cf_FINISHED);
              local_914 = 1;
              if ((IVar6 & 1) == 0) {
                IVar6 = objc_stub::isEqualToString_(local_398,&cf_CAN_RECEIVE);
                local_914 = 1;
                if ((IVar6 & 1) == 0) {
                  IVar6 = objc_stub::containsString_(local_418,&cf__);
                  local_920 = 0;
                  if ((IVar6 & 1) != 0) {
                    IVar6 = objc_stub::isEqualToString_(local_398,&cf_RECEIVED);
                    local_920 = (uint)IVar6 ^ 1;
                  }
                  local_914 = local_920;
                }
              }
              local_46a = (byte)local_914 & 1;
              if ((local_914 & 1) == 0) {
                local_481 = 0;
                IVar6 = objc_stub::objectForKeyedSubscript_(local_360,&cf_taskRights);
                uVar5 = _objc_opt_class(PTR__OBJC_CLASS___NSDictionary_00141748);
                uVar4 = _objc_opt_isKindOfClass(IVar6,uVar5);
                if ((uVar4 & 1) == 0) {
                  local_990 = 0;
                }
                else {
                  local_990 = objc_stub::objectForKeyedSubscript_(local_360,&cf_taskRights);
                  local_481 = 1;
                  local_480 = local_990;
                }
                local_478 = (*(code *)PTR__objc_retain_00124190)(local_990);
                if ((local_481 & 1) != 0) {
                  (*(code *)PTR__objc_release_00124188)(local_480);
                }
                (*(code *)PTR__objc_release_00124188)(IVar6);
                IVar6 = objc_stub::objectForKeyedSubscript_(local_478,&cf_alreadyReceiveAwardCount);
                IVar7 = objc_stub::integerValue(IVar6);
                (*(code *)PTR__objc_release_00124188)(IVar6);
                local_490 = IVar7;
                IVar6 = objc_stub::objectForKeyedSubscript_(local_478,&cf_rightsTimesLimit);
                IVar7 = objc_stub::integerValue(IVar6);
                (*(code *)PTR__objc_release_00124188)(IVar6);
                local_498 = IVar7;
                IVar6 = objc_stub::objectForKeyedSubscript_(local_478,&cf_rightsTimes);
                IVar7 = objc_stub::integerValue(IVar6);
                (*(code *)PTR__objc_release_00124188)(IVar6);
                local_4a0 = IVar7;
                if ((long)local_498 < 1) {
                  IVar6 = objc_stub::objectForKeyedSubscript_
                                    (local_360,local_498,&cf_rightsTimesLimit);
                  local_498 = objc_stub::integerValue(IVar6);
                  (*(code *)PTR__objc_release_00124188)(IVar6);
                }
                if ((long)local_4a0 < 1) {
                  IVar6 = objc_stub::objectForKeyedSubscript_(local_360,local_4a0,&cf_rightsTimes);
                  local_4a0 = objc_stub::integerValue(IVar6);
                  (*(code *)PTR__objc_release_00124188)(IVar6);
                }
                if ((long)local_490 < 1) {
                  IVar6 = objc_stub::objectForKeyedSubscript_(local_360,local_490,&cf_extend);
                  local_4a8 = IVar6;
                  uVar5 = _objc_opt_class(PTR__OBJC_CLASS___NSString_001416d0);
                  uVar4 = _objc_opt_isKindOfClass(IVar6,uVar5);
                  if (((uVar4 & 1) != 0) &&
                     (IVar6 = objc_stub::containsString_(local_4a8,&cf_alreadyReceiveAwardCount),
                     puVar1 = PTR__OBJC_CLASS___NSJSONSerialization_001418c8, (IVar6 & 1) != 0)) {
                    IVar6 = objc_stub::dataUsingEncoding_(local_4a8,4);
                    local_4b0 = NSJSONSerialization::JSONObjectWithData_options_error_
                                          ((ID)puVar1,IVar6,0,0);
                    (*(code *)PTR__objc_release_00124188)(IVar6);
                    IVar6 = objc_stub::objectForKeyedSubscript_
                                      (local_4b0,&cf_alreadyReceiveAwardCount);
                    local_490 = objc_stub::integerValue(IVar6);
                    (*(code *)PTR__objc_release_00124188)(IVar6);
                    local_4b0 = 0;
                  }
                  local_4a8 = 0;
                }
                bVar3 = false;
                if ((local_469 & 1) == 0) {
                  IVar6 = objc_stub::isEqualToString_(local_398,&cf_RECEIVED);
                  bVar3 = (IVar6 & 1) != 0 ||
                          0 < (long)local_498 && (long)local_498 <= (long)local_4a0;
                }
                local_4b1 = bVar3;
                if ((bool)local_4b1 == false) {
                  IVar6 = objc_stub::isEqualToString_(local_398,&cf_TODO);
                  if (((IVar6 & 1) != 0) || ((local_469 & 1) != 0)) {
                    uVar5 = (*(code *)PTR__objc_retain_00124190)(local_2f0);
                    _objc_sync_enter();
                    IVar6 = objc_stub::containsObject_(_gDailyCompletedTasks,local_468);
                    if ((IVar6 & 1) != 0) {
                      objc_stub::removeObject_(_gDailyCompletedTasks,local_468);
                      _saveDailyTaskCache();
                    }
                    _objc_sync_exit(uVar5);
                    (*(code *)PTR__objc_release_00124188)(uVar5);
                  }
                  IVar6 = objc_stub::containsObject_(_gDailyFailedTasks,local_468);
                  if ((IVar6 & 1) == 0) {
                    IVar6 = objc_stub::containsObject_(_gDailyCompletedTasks,local_468);
                    if (((IVar6 & 1) == 0) || ((local_469 & 1) != 0)) {
                      IVar6 = objc_stub::isEqualToString_(local_398,&cf_TODO);
                      if (((IVar6 & 1) != 0) &&
                         (uVar4 = _isSafeOceanTask(local_368,local_3e8), (uVar4 & 1) != 0)) {
                        local_4c0 = _extractTaskBrowseSeconds(local_360,local_3d0,local_3e8);
                        IVar6 = local_350;
                        if (local_4c0 < 1) {
                          local_178 = &cf_action;
                          local_150 = &cf_finish;
                          local_170 = &cf_taskType;
                          local_148 = local_368;
                          local_168 = &cf_sceneCode;
                          local_140 = local_380;
                          local_160 = &cf_title;
                          local_138 = local_3e8;
                          local_158 = &cf_isMultiStage;
                          IVar7 = NSNumber::numberWithBool_
                                            ((ID)PTR__OBJC_CLASS___NSNumber_001417d0,
                                             (ulong)(local_469 & 1));
                          local_130 = IVar7;
                          IVar9 = NSDictionary::dictionaryWithObjects_forKeys_count_
                                            ((ID)PTR__OBJC_CLASS___NSDictionary_00141748,&local_150,
                                             &local_178,5);
                          objc_stub::addObject_(IVar6);
                          (*(code *)PTR__objc_release_00124188)(IVar9);
                          (*(code *)PTR__objc_release_00124188)(IVar7);
                          IVar6 = local_350;
                          local_1e8 = &cf_action;
                          local_1b0 = &cf_receive;
                          local_1e0 = &cf_taskType;
                          local_1a8 = local_368;
                          local_1d8 = &cf_sceneCode;
                          local_1a0 = local_380;
                          local_1d0 = &cf_title;
                          local_198 = local_3e8;
                          local_1c8 = &cf_awardName;
                          IVar7 = objc_stub::isEqualToString_(local_3b0,&cf_RIGHTS);
                          local_190 = &cf_bVxGr;
                          if ((IVar7 & 1) == 0) {
                            local_190 = &cf_wmmVYR;
                          }
                          local_1c0 = &cf_scenePrefix;
                          local_188 = &cf__yGYwmm;
                          local_1b8 = &cf_isMultiStage;
                          IVar7 = NSNumber::numberWithBool_
                                            ((ID)PTR__OBJC_CLASS___NSNumber_001417d0,
                                             (ulong)(local_469 & 1));
                          local_180 = IVar7;
                          IVar9 = NSDictionary::dictionaryWithObjects_forKeys_count_
                                            ((ID)PTR__OBJC_CLASS___NSDictionary_00141748,&local_1b0,
                                             &local_1e8,7);
                          objc_stub::addObject_(IVar6);
                          (*(code *)PTR__objc_release_00124188)(IVar9);
                          (*(code *)PTR__objc_release_00124188)(IVar7);
                        }
                        else {
                          pcVar8 = (cfstringStruct *)
                                   objc_stub::objectForKeyedSubscript_
                                             (local_3d0,local_4c0,&cf_targetUrl);
                          local_4d1 = 0;
                          if (pcVar8 == (cfstringStruct *)0x0) {
                            local_4d0 = (cfstringStruct *)
                                        objc_stub::objectForKeyedSubscript_(local_3d0,&cf_jumpUrl);
                            local_4d1 = 1;
                            if (local_4d0 == (cfstringStruct *)0x0) {
                              local_ad0 = &cf___;
                            }
                            else {
                              local_ad0 = local_4d0;
                            }
                            local_ab8 = local_ad0;
                          }
                          else {
                            local_ab8 = pcVar8;
                          }
                          local_4c8 = (*(code *)PTR__objc_retain_00124190)(local_ab8);
                          if ((local_4d1 & 1) != 0) {
                            (*(code *)PTR__objc_release_00124188)(local_4d0);
                          }
                          (*(code *)PTR__objc_release_00124188)(pcVar8);
                          IVar6 = local_350;
                          local_128 = &cf_action;
                          local_e0 = &cf_browse;
                          local_120 = &cf_taskType;
                          local_d8 = local_368;
                          local_118 = &cf_sceneCode;
                          local_d0 = local_380;
                          local_110 = &cf_title;
                          local_c8 = local_3e8;
                          local_108 = &cf_awardName;
                          IVar7 = objc_stub::isEqualToString_(local_3b0,&cf_RIGHTS);
                          local_c0 = &cf_bVxGr;
                          if ((IVar7 & 1) == 0) {
                            local_c0 = &cf_wmmVYR;
                          }
                          local_100 = &cf_scenePrefix;
                          local_b8 = &cf__yGYwmm;
                          local_f8 = &cf_browseSeconds;
                          IVar7 = NSNumber::numberWithInteger_
                                            ((ID)PTR__OBJC_CLASS___NSNumber_001417d0,local_4c0);
                          local_f0 = &cf_jumpUrl;
                          local_a8 = local_4c8;
                          local_e8 = &cf_isMultiStage;
                          local_b0 = IVar7;
                          IVar9 = NSNumber::numberWithBool_
                                            ((ID)PTR__OBJC_CLASS___NSNumber_001417d0,
                                             (ulong)(local_469 & 1));
                          local_a0 = IVar9;
                          IVar10 = NSDictionary::dictionaryWithObjects_forKeys_count_
                                             ((ID)PTR__OBJC_CLASS___NSDictionary_00141748,&local_e0,
                                              &local_128,9);
                          objc_stub::addObject_(IVar6);
                          (*(code *)PTR__objc_release_00124188)(IVar10);
                          (*(code *)PTR__objc_release_00124188)(IVar9);
                          (*(code *)PTR__objc_release_00124188)(IVar7);
                          local_4c8 = 0;
                        }
                      }
                      local_304 = 0;
                    }
                    else {
                      local_304 = 5;
                    }
                  }
                  else {
                    local_304 = 5;
                  }
                }
                else {
                  uVar5 = (*(code *)PTR__objc_retain_00124190)(local_2f0);
                  _objc_sync_enter();
                  objc_stub::addObject_(_gDailyCompletedTasks,local_468);
                  _saveDailyTaskCache();
                  _objc_sync_exit(uVar5);
                  (*(code *)PTR__objc_release_00124188)(uVar5);
                  local_304 = 5;
                }
                local_478 = 0;
              }
              else {
                uVar5 = (*(code *)PTR__objc_retain_00124190)(local_2f0);
                _objc_sync_enter();
                IVar6 = objc_stub::containsObject_(_gDailyCompletedTasks,local_468);
                if ((IVar6 & 1) != 0) {
                  objc_stub::removeObject_(_gDailyCompletedTasks,local_468);
                }
                IVar6 = objc_stub::containsObject_(_gDailyFailedTasks,local_468);
                if ((IVar6 & 1) != 0) {
                  objc_stub::removeObject_(_gDailyFailedTasks,local_468);
                }
                _saveDailyTaskCache();
                _objc_sync_exit(uVar5);
                (*(code *)PTR__objc_release_00124188)(uVar5);
                IVar6 = local_350;
                local_98 = &cf_action;
                local_60 = &cf_receive;
                local_90 = &cf_taskType;
                local_58 = local_368;
                local_88 = &cf_sceneCode;
                local_50 = local_380;
                local_80 = &cf_title;
                local_48 = local_3e8;
                local_78 = &cf_awardName;
                IVar7 = objc_stub::isEqualToString_(local_3b0,&cf_RIGHTS);
                local_40 = &cf_bVxGr;
                if ((IVar7 & 1) == 0) {
                  local_40 = &cf_wmmVYR;
                }
                local_70 = &cf_scenePrefix;
                local_38 = &cf__yGYwmm;
                local_68 = &cf_isMultiStage;
                IVar7 = NSNumber::numberWithBool_
                                  ((ID)PTR__OBJC_CLASS___NSNumber_001417d0,(ulong)(local_469 & 1));
                local_30 = IVar7;
                IVar9 = NSDictionary::dictionaryWithObjects_forKeys_count_
                                  ((ID)PTR__OBJC_CLASS___NSDictionary_00141748,&local_60,&local_98,7
                                  );
                objc_stub::addObject_(IVar6);
                (*(code *)PTR__objc_release_00124188)(IVar9);
                (*(code *)PTR__objc_release_00124188)(IVar7);
                local_304 = 5;
              }
              local_468 = 0;
            }
          }
          local_420 = 0;
          local_418 = 0;
          local_400 = 0;
          local_3e8 = 0;
          local_3d8 = 0;
          local_3d0 = 0;
          local_3c8 = 0;
          local_3b0 = 0;
          local_398 = 0;
          local_380 = 0;
          local_368 = 0;
        }
        local_360 = 0;
        local_358 = local_358 + 1;
      }
      IVar6 = objc_stub::enableAutoOceanTasks(local_2f0,uVar2 - IVar6);
      if ((IVar6 & 1) == 0) {
        local_304 = 1;
      }
      else {
        IVar6 = objc_stub::count(local_350);
        if (IVar6 == 0) {
          objc_stub::recordStage_(local_2f0,&cf__yGYwmmS_MR_bggHewmmNRNbV_hQS_k);
          local_304 = 1;
        }
        else {
          local_4d2 = 0;
          local_4e0 = 0;
          uVar5 = (*(code *)PTR__objc_retain_00124190)(local_2f0);
          _objc_sync_enter();
          if (_vitalityTaskQueue == 0) {
            IVar7 = NSMutableArray::array((ID)PTR__OBJC_CLASS___NSMutableArray_00141730);
            IVar6 = _vitalityTaskQueue;
            _vitalityTaskQueue = IVar7;
            (*(code *)PTR__objc_release_00124188)(IVar6);
          }
          _memset(auStack_528,0,0x40);
          IVar6 = (*(code *)PTR__objc_retain_00124190)(local_350);
          local_ba8 = objc_stub::countByEnumeratingWithState_objects_count_
                                (IVar6,auStack_528,auStack_268,0x10);
          if (local_ba8 != 0) {
            lVar14 = *local_518;
            local_bb0 = 0;
            do {
              do {
                if (*local_518 - lVar14 != 0) {
                  _objc_enumerationMutation(*local_518 - lVar14,IVar6);
                }
                puVar1 = PTR__OBJC_CLASS___NSString_001416d0;
                local_4e8 = *(ID *)(local_520 + local_bb0 * 8);
                IVar7 = objc_stub::objectForKeyedSubscript_(local_4e8,&cf_sceneCode);
                IVar9 = objc_stub::objectForKeyedSubscript_(local_4e8,&cf_taskType);
                IVar10 = objc_stub::objectForKeyedSubscript_(local_4e8,&cf_action);
                local_530 = NSString::stringWithFormat_((ID)puVar1,&cf_________);
                (*(code *)PTR__objc_release_00124188)(IVar10);
                (*(code *)PTR__objc_release_00124188)(IVar9);
                (*(code *)PTR__objc_release_00124188)(IVar7);
                local_531 = 0;
                _memset(auStack_580,0,0x40);
                IVar7 = (*(code *)PTR__objc_retain_00124190)(_vitalityTaskQueue);
                local_c28 = objc_stub::countByEnumeratingWithState_objects_count_
                                      (IVar7,auStack_580,auStack_2e8,0x10);
                if (local_c28 != 0) {
                  lVar15 = *local_570;
                  local_c30 = 0;
                  do {
                    do {
                      if (*local_570 - lVar15 != 0) {
                        _objc_enumerationMutation(*local_570 - lVar15,IVar7);
                      }
                      puVar1 = PTR__OBJC_CLASS___NSString_001416d0;
                      local_540 = *(ID *)(local_578 + local_c30 * 8);
                      IVar9 = objc_stub::objectForKeyedSubscript_(local_540,&cf_sceneCode);
                      IVar10 = objc_stub::objectForKeyedSubscript_(local_540,&cf_taskType);
                      IVar11 = objc_stub::objectForKeyedSubscript_(local_540,&cf_action);
                      local_588 = NSString::stringWithFormat_((ID)puVar1,&cf_________);
                      (*(code *)PTR__objc_release_00124188)(IVar11);
                      (*(code *)PTR__objc_release_00124188)(IVar10);
                      (*(code *)PTR__objc_release_00124188)(IVar9);
                      IVar9 = objc_stub::isEqualToString_(local_588,local_530);
                      if ((IVar9 & 1) == 0) {
                        local_304 = 0;
                      }
                      else {
                        local_531 = 1;
                        local_304 = 8;
                      }
                      local_588 = 0;
                      if (local_304 != 0) goto LAB_0008ebac;
                      local_c30 = local_c30 + 1;
                    } while (local_c30 < local_c28);
                    local_c28 = objc_stub::countByEnumeratingWithState_objects_count_
                                          (IVar7,auStack_580,auStack_2e8,0x10);
                    local_c30 = 0;
                  } while (local_c28 != 0);
                }
                local_304 = 0;
LAB_0008ebac:
                (*(code *)PTR__objc_release_00124188)(IVar7);
                if ((local_531 & 1) == 0) {
                  objc_stub::addObject_(_vitalityTaskQueue,local_4e8);
                }
                local_530 = 0;
                local_bb0 = local_bb0 + 1;
              } while (local_bb0 < local_ba8);
              local_ba8 = objc_stub::countByEnumeratingWithState_objects_count_
                                    (IVar6,auStack_528,auStack_268,0x10);
              local_bb0 = 0;
            } while (local_ba8 != 0);
          }
          (*(code *)PTR__objc_release_00124188)(IVar6);
          local_4e0 = objc_stub::count(_vitalityTaskQueue);
          bVar13 = _vitalityTaskRunning;
          if (((_vitalityTaskRunning & 1) == 0) && (bVar13 = 0, local_4e0 != 0)) {
            bVar13 = 1;
            _vitalityTaskRunning = 1;
            local_4d2 = 1;
          }
          _objc_sync_exit(bVar13,uVar5);
          (*(code *)PTR__objc_release_00124188)(uVar5);
          IVar6 = local_2f0;
          puVar1 = PTR__OBJC_CLASS___NSString_001416d0;
          if ((local_4d2 & 1) != 0) {
            objc_stub::count(local_350);
            IVar7 = NSString::stringWithFormat_((ID)puVar1,&cf__yGYwmmR);
            objc_stub::recordStage_(IVar6);
            (*(code *)PTR__objc_release_00124188)(IVar7);
            dVar12 = _dispatch_time(0,400000000);
            puVar1 = PTR___dispatch_main_q_00124240;
            local_5b0 = PTR___NSConcreteStackBlock_00124210;
            local_5a8 = 0xc2000000;
            local_5a4 = 0;
            local_5a0 = ___48__AntForestManager_handleOceanTaskListResponse___block_invoke;
            local_598 = &___block_descriptor_40_e8_32s_e5_v8__0l;
            local_590 = (*(code *)PTR__objc_retain_00124190)(local_2f0);
            _dispatch_after(dVar12,puVar1,&local_5b0);
            (*(code *)PTR__objc_release_00124188)(puVar1);
            local_590 = 0;
          }
          local_304 = 0;
        }
      }
      local_350 = 0;
    }
    local_338 = 0;
    local_320 = 0;
    if (local_304 == 0) {
      local_304 = 0;
    }
  }
  local_300 = 0;
  if (*(long *)PTR____stack_chk_guard_00124230 - local_28 != 0) {
                    /* WARNING: Subroutine does not return */
    ___stack_chk_fail(*(long *)PTR____stack_chk_guard_00124230 - local_28);
  }
  return;
}

