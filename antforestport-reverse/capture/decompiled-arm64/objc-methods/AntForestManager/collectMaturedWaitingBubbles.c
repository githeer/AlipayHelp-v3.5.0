
/* WARNING: Function: _objc_retainAutoreleasedReturnValue replaced with injection:
   _objc_retain_fixup */
/* WARNING: Function: _objc_storeStrong replaced with injection: _objc_store_fixup */
/* Function Stack Size: 0x10 bytes */

void AntForestManager::collectMaturedWaitingBubbles(ID param_1,SEL param_2)

{
  undefined *self;
  double dVar1;
  bool bVar2;
  bool bVar3;
  uint uVar4;
  ID IVar5;
  undefined8 uVar6;
  undefined8 uVar7;
  ID IVar8;
  ID IVar9;
  ID IVar10;
  dispatch_queue_t pdVar11;
  dispatch_time_t dVar12;
  long lVar13;
  long lVar14;
  double extraout_d0;
  double extraout_d0_00;
  double extraout_d0_01;
  cfstringStruct *local_8d8;
  ulong local_840;
  ulong local_838;
  ID local_710;
  ID local_6c8;
  ID local_6b0;
  ulong local_670;
  ulong local_668;
  ID local_5b0;
  ID local_598;
  ulong local_560;
  ulong local_558;
  undefined *local_458;
  undefined4 local_450;
  undefined4 local_44c;
  code *local_448;
  undefined *local_440;
  undefined8 local_438;
  undefined8 local_430;
  undefined *local_428;
  undefined4 local_420;
  undefined4 local_41c;
  code *local_418;
  undefined *local_410;
  undefined8 local_408;
  undefined8 local_400;
  byte local_3f1;
  cfstringStruct *local_3f0;
  undefined8 local_3e8;
  ID local_3e0;
  ID local_3d8;
  ID local_3d0;
  undefined1 auStack_3c8 [8];
  long local_3c0;
  long *local_3b8;
  ID local_388;
  ID local_380;
  undefined *local_378;
  undefined4 local_370;
  undefined4 local_36c;
  code *local_368;
  undefined *local_360;
  undefined8 local_358;
  ID local_350;
  ID local_348;
  byte local_339;
  ID local_338;
  byte local_329;
  ID local_328;
  ID local_320;
  ID local_318;
  undefined1 auStack_310 [8];
  long local_308;
  long *local_300;
  ID local_2d0;
  byte local_2c1;
  ID local_2c0;
  ID local_2b8;
  ID local_2b0;
  ID local_2a8;
  byte local_299;
  ID local_298;
  byte local_289;
  ID local_288;
  ID local_280;
  undefined1 auStack_278 [8];
  long local_270;
  long *local_268;
  ID local_238;
  ID local_230;
  int local_228;
  byte local_221;
  ID local_220;
  byte local_211;
  ID local_210;
  long local_208;
  double local_200;
  byte local_1f1;
  ID local_1f0;
  SEL local_1d8;
  ID local_1d0;
  undefined1 auStack_1c8 [128];
  cfstringStruct *local_148;
  cfstringStruct *local_140;
  ID local_138;
  ID local_130;
  undefined1 auStack_128 [128];
  undefined1 auStack_a8 [128];
  long local_28;
  
  local_28 = *(long *)PTR____stack_chk_guard_00124230;
  local_1f1 = 0;
  local_1d8 = param_2;
  local_1d0 = param_1;
  bVar3 = enableAutoCollect(param_1);
  bVar2 = true;
  if ((bVar3 & 1) != 0) {
    local_1f0 = objc_stub::jsBridge(local_1d0);
    local_1f1 = 1;
    bVar2 = local_1f0 == 0;
  }
  if ((local_1f1 & 1) != 0) {
    (*(code *)PTR__objc_release_00124188)(local_1f0);
  }
  if (!bVar2) {
    IVar5 = NSDate::date((ID)PTR__OBJC_CLASS___NSDate_00141768);
    NSDate::timeIntervalSince1970(IVar5);
    (*(code *)PTR__objc_release_00124188)(IVar5);
    local_200 = extraout_d0;
    objc_stub::lastPkInteractionTime(local_1d0);
    dVar1 = local_200;
    if ((extraout_d0_00 <= 0.0) ||
       (objc_stub::lastPkInteractionTime(local_1d0), 25.0 <= dVar1 - extraout_d0_01)) {
      local_208 = (long)(local_200 * 1000.0);
      local_210 = NSMutableArray::array((ID)PTR__OBJC_CLASS___NSMutableArray_00141730);
      local_211 = 0;
      uVar6 = (*(code *)PTR__objc_retain_00124190)(local_1d0);
      _objc_sync_enter();
      local_221 = 0;
      IVar5 = objc_stub::friendsBubbles(local_1d0);
      uVar7 = _objc_opt_class(PTR__OBJC_CLASS___NSMutableDictionary_00141868);
      uVar4 = _objc_opt_isKindOfClass(IVar5,uVar7);
      bVar2 = true;
      if ((uVar4 & 1) != 0) {
        local_220 = objc_stub::friendsBubbles(local_1d0);
        local_221 = 1;
        IVar8 = objc_stub::count(local_220);
        bVar2 = IVar8 == 0;
      }
      if ((local_221 & 1) != 0) {
        (*(code *)PTR__objc_release_00124188)(local_220);
      }
      (*(code *)PTR__objc_release_00124188)(IVar5);
      if (bVar2) {
        local_228 = 1;
      }
      else {
        IVar5 = objc_stub::friendsBubbles(local_1d0);
        IVar8 = objc_stub::allKeys(IVar5);
        local_230 = objc_stub::copy(IVar8);
        (*(code *)PTR__objc_release_00124188)(IVar8);
        (*(code *)PTR__objc_release_00124188)(IVar5);
        _memset(auStack_278,0,0x40);
        IVar5 = (*(code *)PTR__objc_retain_00124190)(local_230);
        local_558 = objc_stub::countByEnumeratingWithState_objects_count_
                              (IVar5,auStack_278,auStack_a8,0x10);
        if (local_558 != 0) {
          lVar14 = *local_268;
          local_560 = 0;
          do {
            do {
              if (*local_268 - lVar14 != 0) {
                _objc_enumerationMutation(*local_268 - lVar14,IVar5);
              }
              IVar8 = *(ID *)(local_270 + local_560 * 8);
              local_289 = 0;
              local_299 = 0;
              local_238 = IVar8;
              uVar7 = _objc_opt_class(PTR__OBJC_CLASS___NSString_001416d0);
              uVar4 = _objc_opt_isKindOfClass(IVar8,uVar7);
              if ((uVar4 & 1) == 0) {
                uVar4 = _objc_opt_respondsToSelector(local_238,PTR_s_stringValue_00140c98);
                if ((uVar4 & 1) == 0) {
                  local_5b0 = NSString::stringWithFormat_
                                        ((ID)PTR__OBJC_CLASS___NSString_001416d0,&cf___);
                  local_299 = 1;
                  local_298 = local_5b0;
                }
                else {
                  local_5b0 = objc_stub::stringValue(local_238);
                  local_289 = 1;
                  local_288 = local_5b0;
                }
                local_598 = local_5b0;
              }
              else {
                local_598 = local_238;
              }
              local_280 = (*(code *)PTR__objc_retain_00124190)(local_598);
              if ((local_299 & 1) != 0) {
                (*(code *)PTR__objc_release_00124188)(local_298);
              }
              if ((local_289 & 1) != 0) {
                (*(code *)PTR__objc_release_00124188)(local_288);
              }
              IVar8 = objc_stub::friendsBubbles(local_1d0);
              local_2a8 = objc_stub::objectForKeyedSubscript_(IVar8,local_238);
              (*(code *)PTR__objc_release_00124188)(IVar8);
              IVar8 = local_2a8;
              uVar7 = _objc_opt_class(PTR__OBJC_CLASS___NSDictionary_00141748);
              uVar4 = _objc_opt_isKindOfClass(IVar8,uVar7);
              if (((uVar4 & 1) == 0) || (IVar8 = objc_stub::length(local_280), IVar8 == 0)) {
                IVar8 = objc_stub::friendsBubbles(local_1d0);
                objc_stub::removeObjectForKey_(IVar8,local_238);
                (*(code *)PTR__objc_release_00124188)(IVar8);
                local_211 = 1;
                local_228 = 4;
              }
              else {
                local_2b0 = (*(code *)PTR__objc_retain_00124190)(local_2a8);
                self = PTR__OBJC_CLASS___NSMutableDictionary_00141868;
                IVar8 = objc_stub::count(local_2b0);
                local_2b8 = NSMutableDictionary::dictionaryWithCapacity_((ID)self,IVar8);
                IVar8 = objc_stub::allKeys(local_2b0);
                local_2c0 = objc_stub::copy(IVar8);
                (*(code *)PTR__objc_release_00124188)(IVar8);
                local_2c1 = 0;
                _memset(auStack_310,0,0x40);
                IVar8 = (*(code *)PTR__objc_retain_00124190)(local_2c0);
                local_668 = objc_stub::countByEnumeratingWithState_objects_count_
                                      (IVar8,auStack_310,auStack_128,0x10);
                if (local_668 != 0) {
                  lVar13 = *local_300;
                  local_670 = 0;
                  do {
                    do {
                      if (*local_300 - lVar13 != 0) {
                        _objc_enumerationMutation(*local_300 - lVar13,IVar8);
                      }
                      local_2d0 = *(ID *)(local_308 + local_670 * 8);
                      local_318 = objc_stub::objectForKeyedSubscript_(local_2b0,local_2d0);
                      IVar10 = local_2d0;
                      local_329 = 0;
                      local_339 = 0;
                      uVar7 = _objc_opt_class(PTR__OBJC_CLASS___NSString_001416d0);
                      uVar4 = _objc_opt_isKindOfClass(IVar10,uVar7);
                      if ((uVar4 & 1) == 0) {
                        uVar4 = _objc_opt_respondsToSelector(local_2d0,PTR_s_stringValue_00140c98);
                        if ((uVar4 & 1) == 0) {
                          local_6c8 = NSString::stringWithFormat_
                                                ((ID)PTR__OBJC_CLASS___NSString_001416d0,&cf___);
                          local_339 = 1;
                          local_338 = local_6c8;
                        }
                        else {
                          local_6c8 = objc_stub::stringValue(local_2d0);
                          local_329 = 1;
                          local_328 = local_6c8;
                        }
                        local_6b0 = local_6c8;
                      }
                      else {
                        local_6b0 = local_2d0;
                      }
                      local_320 = (*(code *)PTR__objc_retain_00124190)(local_6b0);
                      if ((local_339 & 1) != 0) {
                        (*(code *)PTR__objc_release_00124188)(local_338);
                      }
                      if ((local_329 & 1) != 0) {
                        (*(code *)PTR__objc_release_00124188)(local_328);
                      }
                      IVar10 = local_2d0;
                      uVar7 = _objc_opt_class(PTR__OBJC_CLASS___NSString_001416d0);
                      uVar4 = _objc_opt_isKindOfClass(IVar10,uVar7);
                      if ((uVar4 & 1) == 0) {
                        local_2c1 = 1;
                      }
                      uVar4 = _objc_opt_respondsToSelector(local_318,PTR_s_longLongValue_0013feb8);
                      if ((uVar4 & 1) == 0) {
                        local_710 = 0;
                      }
                      else {
                        local_710 = objc_stub::longLongValue(local_318);
                      }
                      local_348 = local_710;
                      if (((long)local_710 < 1) || (3600000 < (long)(local_208 - local_710))) {
                        local_2c1 = 1;
                      }
                      else if (local_208 < (long)local_710) {
                        IVar10 = objc_stub::length(local_320,local_208 - local_710);
                        if (IVar10 != 0) {
                          IVar10 = NSNumber::numberWithLongLong_
                                             ((ID)PTR__OBJC_CLASS___NSNumber_001417d0,local_348);
                          objc_stub::setObject_forKeyedSubscript_(local_2b8,IVar10,local_320);
                          (*(code *)PTR__objc_release_00124188)(IVar10);
                        }
                      }
                      else {
                        local_2c1 = 1;
                        IVar10 = objc_stub::length(local_280);
                        if ((IVar10 != 0) &&
                           (IVar9 = objc_stub::length(local_320), IVar10 = local_210, IVar9 != 0)) {
                          local_148 = &cf_userId;
                          local_138 = local_280;
                          local_140 = &cf_bubbleId;
                          local_130 = local_320;
                          IVar9 = NSDictionary::dictionaryWithObjects_forKeys_count_
                                            ((ID)PTR__OBJC_CLASS___NSDictionary_00141748,&local_138,
                                             &local_148,2);
                          objc_stub::addObject_(IVar10);
                          (*(code *)PTR__objc_release_00124188)(IVar9);
                        }
                      }
                      local_320 = 0;
                      local_318 = 0;
                      local_670 = local_670 + 1;
                    } while (local_670 < local_668);
                    local_668 = objc_stub::countByEnumeratingWithState_objects_count_
                                          (IVar8,auStack_310,auStack_128,0x10);
                    local_670 = 0;
                  } while (local_668 != 0);
                }
                (*(code *)PTR__objc_release_00124188)(IVar8);
                IVar8 = local_238;
                uVar7 = _objc_opt_class(PTR__OBJC_CLASS___NSString_001416d0);
                uVar4 = _objc_opt_isKindOfClass(IVar8,uVar7);
                if ((uVar4 & 1) == 0) {
                  IVar8 = objc_stub::friendsBubbles(local_1d0);
                  objc_stub::removeObjectForKey_(IVar8,local_238);
                  (*(code *)PTR__objc_release_00124188)(IVar8);
                  local_2c1 = 1;
                }
                IVar8 = objc_stub::count(local_2b8);
                if (IVar8 == 0) {
                  IVar8 = objc_stub::friendsBubbles(local_1d0,0);
                  objc_stub::removeObjectForKey_(IVar8,local_238);
                  (*(code *)PTR__objc_release_00124188)(IVar8);
                  local_211 = 1;
                }
                else {
                  if ((local_2c1 & 1) == 0) {
                    IVar8 = objc_stub::count(local_2b0);
                    IVar10 = objc_stub::count(local_2b8);
                    if (IVar8 == IVar10) goto LAB_00053340;
                  }
                  IVar8 = local_2b8;
                  IVar10 = objc_stub::friendsBubbles(local_1d0);
                  objc_stub::setObject_forKeyedSubscript_(IVar10,IVar8,local_280);
                  (*(code *)PTR__objc_release_00124188)(IVar10);
                  local_211 = 1;
                }
LAB_00053340:
                local_2c0 = 0;
                local_2b8 = 0;
                local_2b0 = 0;
                local_228 = 0;
              }
              local_2a8 = 0;
              local_280 = 0;
              local_560 = local_560 + 1;
            } while (local_560 < local_558);
            local_558 = objc_stub::countByEnumeratingWithState_objects_count_
                                  (IVar5,auStack_278,auStack_a8,0x10);
            local_560 = 0;
          } while (local_558 != 0);
        }
        (*(code *)PTR__objc_release_00124188)(IVar5);
        local_230 = 0;
        local_228 = 0;
      }
      _objc_sync_exit(uVar6);
      (*(code *)PTR__objc_release_00124188)(uVar6);
      if (local_228 == 0) {
        if ((local_211 & 1) != 0) {
          local_350 = 0;
          uVar6 = (*(code *)PTR__objc_retain_00124190)(local_1d0);
          _objc_sync_enter();
          IVar8 = objc_stub::friendsBubbles(local_1d0);
          IVar10 = objc_stub::copy(IVar8);
          IVar5 = local_350;
          local_350 = IVar10;
          (*(code *)PTR__objc_release_00124188)(IVar5);
          (*(code *)PTR__objc_release_00124188)(IVar8);
          _objc_sync_exit(uVar6);
          (*(code *)PTR__objc_release_00124188)(uVar6);
          if (local_350 != 0) {
            pdVar11 = _dispatch_get_global_queue(-2,0);
            local_378 = PTR___NSConcreteStackBlock_00124210;
            local_370 = 0xc2000000;
            local_36c = 0;
            local_368 = ___48__AntForestManager_collectMaturedWaitingBubbles__block_invoke;
            local_360 = &___block_descriptor_40_e8_32s_e5_v8__0l;
            local_358 = (*(code *)PTR__objc_retain_00124190)(local_350);
            _dispatch_async(pdVar11,&local_378);
            (*(code *)PTR__objc_release_00124188)(pdVar11);
            local_358 = 0;
          }
          local_350 = 0;
        }
        IVar5 = objc_stub::count(local_210);
        if (IVar5 != 0) {
          local_380 = NSMutableSet::set((ID)PTR__OBJC_CLASS___NSMutableSet_001418d8);
          _memset(auStack_3c8,0,0x40);
          IVar5 = (*(code *)PTR__objc_retain_00124190)(local_210);
          local_838 = objc_stub::countByEnumeratingWithState_objects_count_
                                (IVar5,auStack_3c8,auStack_1c8,0x10);
          if (local_838 != 0) {
            lVar14 = *local_3b8;
            local_840 = 0;
            do {
              do {
                if (*local_3b8 - lVar14 != 0) {
                  _objc_enumerationMutation(*local_3b8 - lVar14,IVar5);
                }
                local_388 = *(ID *)(local_3c0 + local_840 * 8);
                local_3d0 = objc_stub::objectForKeyedSubscript_(local_388,&cf_userId);
                local_3d8 = objc_stub::objectForKeyedSubscript_(local_388,&cf_bubbleId);
                IVar8 = local_3d0;
                uVar6 = _objc_opt_class(PTR__OBJC_CLASS___NSString_001416d0);
                uVar4 = _objc_opt_isKindOfClass(IVar8,uVar6);
                if (((uVar4 & 1) == 0) ||
                   (IVar10 = objc_stub::length(local_3d0), IVar8 = local_3d8, IVar10 == 0)) {
LAB_00053828:
                  local_228 = 8;
                }
                else {
                  uVar6 = _objc_opt_class(PTR__OBJC_CLASS___NSString_001416d0);
                  uVar4 = _objc_opt_isKindOfClass(IVar8,uVar6);
                  if (((uVar4 & 1) == 0) || (IVar8 = objc_stub::length(local_3d8), IVar8 == 0))
                  goto LAB_00053828;
                  local_3e0 = objc_stub::friendDisplayNameForUser_(local_1d0,local_3d0);
                  IVar8 = local_3d0;
                  local_3f1 = 0;
                  IVar10 = objc_stub::myUserId(local_1d0);
                  IVar8 = objc_stub::isEqualToString_(IVar8);
                  if ((IVar8 & 1) == 0) {
                    local_8d8 = (cfstringStruct *)
                                NSString::stringWithFormat_
                                          ((ID)PTR__OBJC_CLASS___NSString_001416d0,&cf__YS_);
                    local_3f1 = 1;
                    local_3f0 = local_8d8;
                  }
                  else {
                    local_8d8 = &cf__;
                  }
                  local_3e8 = (*(code *)PTR__objc_retain_00124190)(local_8d8);
                  if ((local_3f1 & 1) != 0) {
                    (*(code *)PTR__objc_release_00124188)(local_3f0);
                  }
                  (*(code *)PTR__objc_release_00124188)(IVar10);
                  IVar8 = local_1d0;
                  IVar10 = NSString::stringWithFormat_
                                     ((ID)PTR__OBJC_CLASS___NSString_001416d0,&cf__);
                  objc_stub::recordStage_(IVar8);
                  (*(code *)PTR__objc_release_00124188)(IVar10);
                  uVar6 = _globalSerialQueueCollect;
                  local_428 = PTR___NSConcreteStackBlock_00124210;
                  local_420 = 0xc2000000;
                  local_41c = 0;
                  local_418 = ___48__AntForestManager_collectMaturedWaitingBubbles__block_invoke_2;
                  local_410 = &___block_descriptor_48_e8_32s40s_e5_v8__0l;
                  local_408 = (*(code *)PTR__objc_retain_00124190)(local_3d0);
                  local_400 = (*(code *)PTR__objc_retain_00124190)(local_3d8);
                  _dispatch_async(uVar6,&local_428);
                  IVar8 = objc_stub::containsObject_(local_380,local_3d0);
                  if ((IVar8 & 1) == 0) {
                    objc_stub::addObject_(local_380,local_3d0);
                    dVar12 = _dispatch_time(0,300000000);
                    uVar6 = _globalSerialQueueQuery;
                    local_458 = PTR___NSConcreteStackBlock_00124210;
                    local_450 = 0xc2000000;
                    local_44c = 0;
                    local_448 = ___48__AntForestManager_collectMaturedWaitingBubbles__block_invoke_3
                    ;
                    local_440 = &___block_descriptor_48_e8_32s40s_e5_v8__0l;
                    local_438 = (*(code *)PTR__objc_retain_00124190)(local_3d0);
                    local_430 = (*(code *)PTR__objc_retain_00124190)(local_1d0);
                    _dispatch_after(dVar12,uVar6,&local_458);
                    local_430 = 0;
                    local_438 = 0;
                  }
                  local_400 = 0;
                  local_408 = 0;
                  local_3e8 = 0;
                  local_3e0 = 0;
                  local_228 = 0;
                }
                local_3d8 = 0;
                local_3d0 = 0;
                local_840 = local_840 + 1;
              } while (local_840 < local_838);
              local_838 = objc_stub::countByEnumeratingWithState_objects_count_
                                    (IVar5,auStack_3c8,auStack_1c8,0x10);
              local_840 = 0;
            } while (local_838 != 0);
          }
          (*(code *)PTR__objc_release_00124188)(IVar5);
          local_380 = 0;
        }
        local_228 = 0;
      }
      local_210 = 0;
    }
  }
  if (*(long *)PTR____stack_chk_guard_00124230 - local_28 != 0) {
                    /* WARNING: Subroutine does not return */
    ___stack_chk_fail(*(long *)PTR____stack_chk_guard_00124230 - local_28);
  }
  return;
}

