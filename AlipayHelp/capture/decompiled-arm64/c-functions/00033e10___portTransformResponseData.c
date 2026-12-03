
/* WARNING: Function: _objc_storeStrong replaced with injection: _objc_store_fixup */
/* WARNING: Function: _objc_retainAutoreleasedReturnValue replaced with injection:
   _objc_retain_fixup */
/* WARNING: Function: _objc_autoreleaseReturnValue replaced with injection: _objc_retain_fixup */
/* WARNING: Function: _objc_retainAutoreleaseReturnValue replaced with injection: _objc_retain_fixup
    */

undefined8 _portTransformResponseData(ID param_1,undefined8 param_2,ID param_3)

{
  bool bVar1;
  bool bVar2;
  bool bVar3;
  undefined *puVar4;
  double dVar5;
  bool bVar6;
  bool bVar7;
  undefined1 uVar8;
  byte bVar9;
  bool bVar10;
  ulong uVar11;
  undefined8 uVar12;
  ID IVar13;
  ID IVar14;
  dispatch_time_t dVar15;
  ID IVar16;
  ID IVar17;
  long lVar18;
  double extraout_d0;
  double extraout_d0_00;
  double extraout_d0_01;
  ID local_b10;
  ulong local_a60;
  ulong local_a58;
  ID local_9f0;
  ID local_9e0;
  byte local_978;
  byte local_974;
  uint local_94c;
  uint local_948;
  uint local_940;
  uint local_93c;
  uint local_92c;
  ID local_928;
  ID local_8e0;
  byte local_800;
  byte local_7fc;
  ID local_7d8;
  ulong local_788;
  ulong local_780;
  ID local_738;
  cfstringStruct *local_730;
  cfstringStruct *local_720;
  cfstringStruct *local_710;
  cfstringStruct *local_700;
  ID local_6f0;
  ID local_6e0;
  ID local_690;
  ID local_678;
  ID local_668;
  ID local_658;
  ID local_648;
  ID local_638;
  ID local_628;
  undefined1 auStack_608 [8];
  long local_600;
  long *local_5f8;
  ID local_5c8;
  byte local_5bc;
  byte local_5bb;
  byte local_5ba;
  undefined1 local_5b9;
  ID local_5b8;
  byte local_5ab;
  byte local_5aa;
  byte local_5a9;
  ID local_5a8;
  byte local_599;
  ID local_598;
  byte local_589;
  ID local_588;
  byte local_579;
  ID local_578;
  byte local_569;
  ID local_568;
  byte local_559;
  ID local_558;
  byte local_549;
  ID local_548;
  byte local_539;
  ID local_538;
  long local_530;
  undefined *local_528;
  undefined4 local_520;
  undefined4 local_51c;
  code *local_518;
  undefined *local_510;
  undefined8 local_508;
  undefined1 local_4fa;
  byte local_4f9;
  ID local_4f8;
  byte local_4e9;
  ID local_4e8;
  byte local_4d9;
  ID local_4d8;
  byte local_4c9;
  ID local_4c8;
  byte local_4b9;
  ID local_4b8;
  byte local_4a9;
  ID local_4a8;
  byte local_499;
  ID local_498;
  byte local_489;
  ID local_488;
  byte local_479;
  ID local_478;
  byte local_469;
  ID local_468;
  undefined1 local_45b;
  byte local_45a;
  byte local_459;
  ID local_458;
  byte local_449;
  ID local_448;
  byte local_439;
  ID local_438;
  byte local_429;
  ID local_428;
  byte local_419;
  undefined *local_418;
  undefined4 local_410;
  undefined4 local_40c;
  code *local_408;
  undefined *local_400;
  undefined8 local_3f8;
  undefined1 local_3e9;
  undefined *local_3e8;
  undefined4 local_3e0;
  undefined4 local_3dc;
  code *local_3d8;
  undefined *local_3d0;
  undefined8 local_3c8;
  undefined1 local_3ba;
  char local_3b9;
  ID local_3b8;
  byte local_3a9;
  ID local_3a8;
  byte local_399;
  ID local_398;
  byte local_389;
  ID local_388;
  byte local_379;
  ID local_378;
  byte local_369;
  ID local_368;
  byte local_359;
  ID local_358;
  byte local_349;
  ID local_348;
  byte local_339;
  ID local_338;
  byte local_329;
  ID local_328;
  byte local_319;
  ID local_318;
  byte local_309;
  ID local_308;
  byte local_2f9;
  ID local_2f8;
  byte local_2e9;
  ID local_2e8;
  byte local_2d9;
  ID local_2d8;
  byte local_2c9;
  ID local_2c8;
  byte local_2b9;
  ID local_2b8;
  undefined1 local_2aa;
  char local_2a9;
  ID local_2a8;
  undefined1 local_2a0;
  byte local_29f;
  byte local_29e;
  byte local_29d;
  byte local_29c;
  byte local_29b;
  byte local_29a;
  byte local_299;
  ID local_298;
  bool local_289;
  ID local_288;
  ID local_280;
  undefined1 auStack_278 [8];
  long local_270;
  long *local_268;
  undefined8 local_238;
  ID local_230;
  double local_228;
  ID local_220;
  byte local_211;
  ID local_210;
  ID local_208;
  byte local_1f9;
  cfstringStruct *local_1f8;
  byte local_1e9;
  ID local_1e8;
  byte local_1d9;
  cfstringStruct *local_1d8;
  ID local_1d0;
  byte local_1c1;
  cfstringStruct *local_1c0;
  byte local_1b1;
  ID local_1b0;
  byte local_1a1;
  cfstringStruct *local_1a0;
  ID local_198;
  byte local_18a;
  bool local_189;
  ID local_188;
  ID local_180;
  ID local_178;
  ID local_170;
  undefined4 local_164;
  ID local_160;
  ID local_158;
  undefined8 local_150;
  ID local_148;
  undefined8 local_140;
  undefined **local_138;
  undefined8 *local_130;
  undefined1 auStack_128 [128];
  undefined1 auStack_a8 [128];
  long local_28;
  
  local_28 = *(long *)PTR____stack_chk_guard_00124230;
  local_158 = param_3;
  local_150 = param_2;
  local_148 = param_1;
  local_160 = _forestControllerForBridge(param_1);
  uVar11 = _isEnergyRain(0,local_160);
  if ((uVar11 & 1) != 0) {
    if (_originalTransformResponseData == (code *)0x0) {
      local_140 = (*(code *)PTR__objc_retain_00124190)(local_158);
    }
    else {
      local_140 = (*_originalTransformResponseData)(local_148,local_150,local_158);
    }
    goto LAB_000377b0;
  }
  local_170 = AntForestManager::sharedInstance((ID)PTR_AntForestManager_001416e8);
  IVar13 = local_158;
  uVar12 = _objc_opt_class(PTR__OBJC_CLASS___NSDictionary_00141748);
  uVar11 = _objc_opt_isKindOfClass(IVar13,uVar12);
  if ((uVar11 & 1) == 0) {
    local_6e0 = 0;
  }
  else {
    local_6e0 = local_158;
  }
  local_178 = (*(code *)PTR__objc_retain_00124190)(local_6e0);
  IVar13 = objc_stub::objectForKeyedSubscript_(local_178,&cf_resData);
  uVar12 = _objc_opt_class(PTR__OBJC_CLASS___NSDictionary_00141748);
  uVar11 = _objc_opt_isKindOfClass(IVar13,uVar12);
  local_189 = false;
  bVar6 = (uVar11 & 1) == 0;
  if (bVar6) {
    local_6f0 = 0;
  }
  else {
    local_6f0 = objc_stub::objectForKeyedSubscript_(local_178,&cf_resData);
    local_188 = local_6f0;
  }
  local_189 = !bVar6;
  local_180 = (*(code *)PTR__objc_retain_00124190)(local_6f0);
  if ((local_189 & 1U) != 0) {
    (*(code *)PTR__objc_release_00124188)(local_188);
  }
  (*(code *)PTR__objc_release_00124188)(IVar13);
  local_130 = &_portTransformResponseData_sRespDedupOnce;
  local_138 = &___block_literal_global_2114;
  if (_portTransformResponseData_sRespDedupOnce + 1 != 0) {
    _dispatch_once(_portTransformResponseData_sRespDedupOnce + 1,
                   &_portTransformResponseData_sRespDedupOnce,&___block_literal_global_2114);
  }
  local_138 = (undefined **)0x0;
  local_18a = 0;
  IVar13 = objc_stub::objectForKeyedSubscript_(local_178,&cf_callbackId);
  uVar12 = _objc_opt_class(PTR__OBJC_CLASS___NSString_001416d0);
  uVar11 = _objc_opt_isKindOfClass(IVar13,uVar12);
  local_1a1 = 0;
  local_1b1 = 0;
  local_1c1 = 0;
  if ((uVar11 & 1) == 0) {
    IVar14 = objc_stub::objectForKeyedSubscript_(local_178,&cf_responseId);
    local_1b1 = 1;
    local_1b0 = IVar14;
    uVar12 = _objc_opt_class(PTR__OBJC_CLASS___NSString_001416d0);
    uVar11 = _objc_opt_isKindOfClass(IVar14,uVar12);
    if ((uVar11 & 1) == 0) {
      local_710 = &cf___;
    }
    else {
      local_710 = (cfstringStruct *)objc_stub::objectForKeyedSubscript_(local_178,&cf_responseId);
      local_1c1 = 1;
      local_1c0 = local_710;
    }
    local_700 = local_710;
  }
  else {
    local_700 = (cfstringStruct *)objc_stub::objectForKeyedSubscript_(local_178,&cf_callbackId);
    local_1a1 = 1;
    local_1a0 = local_700;
  }
  local_198 = (*(code *)PTR__objc_retain_00124190)(local_700);
  if ((local_1c1 & 1) != 0) {
    (*(code *)PTR__objc_release_00124188)(local_1c0);
  }
  if ((local_1b1 & 1) != 0) {
    (*(code *)PTR__objc_release_00124188)(local_1b0);
  }
  if ((local_1a1 & 1) != 0) {
    (*(code *)PTR__objc_release_00124188)(local_1a0);
  }
  (*(code *)PTR__objc_release_00124188)(IVar13);
  IVar13 = objc_stub::objectForKeyedSubscript_(local_178,&cf_operationType);
  uVar12 = _objc_opt_class(PTR__OBJC_CLASS___NSString_001416d0);
  uVar11 = _objc_opt_isKindOfClass(IVar13,uVar12);
  local_1d9 = 0;
  local_1e9 = 0;
  local_1f9 = 0;
  if ((uVar11 & 1) == 0) {
    IVar14 = objc_stub::objectForKeyedSubscript_(local_180,&cf_operationType);
    local_1e9 = 1;
    local_1e8 = IVar14;
    uVar12 = _objc_opt_class(PTR__OBJC_CLASS___NSString_001416d0);
    uVar11 = _objc_opt_isKindOfClass(IVar14,uVar12);
    if ((uVar11 & 1) == 0) {
      local_730 = &cf___;
    }
    else {
      local_730 = (cfstringStruct *)objc_stub::objectForKeyedSubscript_(local_180,&cf_operationType)
      ;
      local_1f9 = 1;
      local_1f8 = local_730;
    }
    local_720 = local_730;
  }
  else {
    local_720 = (cfstringStruct *)objc_stub::objectForKeyedSubscript_(local_178,&cf_operationType);
    local_1d9 = 1;
    local_1d8 = local_720;
  }
  local_1d0 = (*(code *)PTR__objc_retain_00124190)(local_720);
  if ((local_1f9 & 1) != 0) {
    (*(code *)PTR__objc_release_00124188)(local_1f8);
  }
  if ((local_1e9 & 1) != 0) {
    (*(code *)PTR__objc_release_00124188)(local_1e8);
  }
  if ((local_1d9 & 1) != 0) {
    (*(code *)PTR__objc_release_00124188)(local_1d8);
  }
  (*(code *)PTR__objc_release_00124188)(IVar13);
  IVar13 = objc_stub::length(local_198);
  if ((IVar13 != 0) || ((IVar13 = objc_stub::length(local_1d0), IVar13 != 0 && (local_180 != 0)))) {
    local_211 = 0;
    if (local_180 == 0) {
      local_738 = 0;
    }
    else {
      local_210 = NSString::stringWithFormat_((ID)PTR__OBJC_CLASS___NSString_001416d0,&cf___);
      local_211 = 1;
      local_738 = NSString::hash(local_210);
    }
    if ((local_211 & 1) != 0) {
      (*(code *)PTR__objc_release_00124188)(local_210);
    }
    local_208 = local_738;
    local_220 = NSString::stringWithFormat_((ID)PTR__OBJC_CLASS___NSString_001416d0,&cf________lu);
    IVar13 = NSDate::date((ID)PTR__OBJC_CLASS___NSDate_00141768);
    NSDate::timeIntervalSince1970(IVar13);
    (*(code *)PTR__objc_release_00124188)(IVar13);
    local_228 = extraout_d0;
    objc_stub::lock(_portTransformResponseData_sRespKeyLock);
    local_230 = objc_stub::objectForKeyedSubscript_
                          (_portTransformResponseData_sRespKeyTime,local_220);
    dVar5 = local_228;
    if ((local_230 == 0) || (objc_stub::doubleValue(local_230), 1.5 <= dVar5 - extraout_d0_00)) {
      IVar13 = NSNumber::numberWithDouble_((ID)PTR__OBJC_CLASS___NSNumber_001417d0,local_228);
      objc_stub::setObject_forKeyedSubscript_
                (_portTransformResponseData_sRespKeyTime,IVar13,local_220);
      (*(code *)PTR__objc_release_00124188)(IVar13);
    }
    else {
      local_18a = 1;
    }
    IVar13 = objc_stub::count(_portTransformResponseData_sRespKeyTime);
    if (200 < IVar13) {
      _memset(auStack_278,0,0x40);
      IVar13 = objc_stub::allKeys(_portTransformResponseData_sRespKeyTime);
      local_780 = objc_stub::countByEnumeratingWithState_objects_count_
                            (IVar13,auStack_278,auStack_a8,0x10);
      if (local_780 != 0) {
        lVar18 = *local_268;
        local_788 = 0;
        do {
          do {
            if (*local_268 - lVar18 != 0) {
              _objc_enumerationMutation(*local_268 - lVar18,IVar13);
            }
            dVar5 = local_228;
            local_238 = *(undefined8 *)(local_270 + local_788 * 8);
            IVar14 = objc_stub::objectForKeyedSubscript_
                               (_portTransformResponseData_sRespKeyTime,local_238);
            objc_stub::doubleValue(IVar14);
            (*(code *)PTR__objc_release_00124188)(IVar14);
            if (30.0 < dVar5 - extraout_d0_01) {
              objc_stub::removeObjectForKey_(_portTransformResponseData_sRespKeyTime,local_238);
            }
            local_788 = local_788 + 1;
          } while (local_788 < local_780);
          local_780 = objc_stub::countByEnumeratingWithState_objects_count_
                                (IVar13,auStack_278,auStack_a8,0x10);
          local_788 = 0;
        } while (local_780 != 0);
      }
      (*(code *)PTR__objc_release_00124188)(IVar13);
    }
    objc_stub::unlock(_portTransformResponseData_sRespKeyLock);
    local_230 = 0;
    local_220 = 0;
  }
  local_1d0 = 0;
  local_198 = 0;
  if ((local_18a & 1) == 0) {
    uVar11 = _objc_opt_respondsToSelector(local_160,PTR_s_url_00140e80);
    local_289 = false;
    bVar6 = (uVar11 & 1) == 0;
    if (bVar6) {
      local_7d8 = 0;
    }
    else {
      local_7d8 = objc_stub::url(local_160);
      local_288 = local_7d8;
    }
    local_289 = !bVar6;
    local_280 = (*(code *)PTR__objc_retain_00124190)(local_7d8);
    if ((local_289 & 1U) != 0) {
      (*(code *)PTR__objc_release_00124188)(local_288);
    }
    if (local_280 == 0) {
      local_298 = objc_stub::effectiveUrlForBridge_(local_170,local_148);
      IVar13 = objc_stub::length(local_298);
      if (IVar13 != 0) {
        IVar14 = NSURL::URLWithString_((ID)PTR__OBJC_CLASS___NSURL_00141888,local_298);
        IVar13 = local_280;
        local_280 = IVar14;
        (*(code *)PTR__objc_release_00124188)(IVar13);
      }
      local_298 = 0;
    }
    if ((local_280 == 0) || (uVar11 = _isPkOrChallengeURL(local_280), (uVar11 & 1) == 0)) {
      local_7fc = 0;
      if (local_280 != 0) {
        local_7fc = _isForestHomeURL(local_280);
      }
      local_299 = local_7fc & 1;
      IVar13 = objc_stub::jsBridge(local_170);
      bVar6 = IVar13 == local_148;
      (*(code *)PTR__objc_release_00124188)();
      local_800 = 0;
      local_29a = bVar6;
      if (local_280 != 0) {
        bVar10 = AntForestManager::isManorURL_((ID)PTR_AntForestManager_001416e8,local_280);
        local_800 = (byte)bVar10;
      }
      local_29b = local_800 & 1;
      bVar9 = 0;
      if (local_280 != 0) {
        bVar9 = _isFarmURL(local_280);
      }
      local_29c = bVar9 & 1;
      local_29d = 0;
      if ((((local_299 & 1) != 0) ||
          (((((local_29a & 1) != 0 && ((local_29b & 1) == 0)) && ((bVar9 & 1) == 0)) ||
           (uVar11 = _isForestResponse(local_158), (uVar11 & 1) != 0)))) &&
         (((local_29b & 1) == 0 && ((local_29c & 1) == 0)))) {
        local_29d = 1;
      }
      local_29e = 0;
      local_29f = 0;
      if ((local_29d & 1) == 0) {
        bVar10 = AntForestManager::isManorResponse_((ID)PTR_AntForestManager_001416e8,local_158);
        local_2a0 = (undefined1)bVar10;
        local_2a9 = '\0';
        bVar6 = true;
        if (((local_29b & 1) == 0) && (bVar6 = true, (bVar10 & 1) == 0)) {
          local_2a8 = objc_stub::manorBridge(local_170);
          local_2a9 = '\x01';
          bVar6 = local_2a8 == local_148;
        }
        local_29e = bVar6;
        if (local_2a9 != '\0') {
          (*(code *)PTR__objc_release_00124188)(local_2a8);
        }
        IVar13 = objc_stub::objectForKeyedSubscript_(local_180,&cf_manureFactory);
        local_2b9 = 0;
        local_2c9 = 0;
        local_2d9 = 0;
        local_2e9 = 0;
        local_2f9 = 0;
        local_309 = 0;
        local_319 = 0;
        local_329 = 0;
        local_339 = 0;
        local_349 = 0;
        local_359 = 0;
        local_369 = 0;
        local_379 = 0;
        local_389 = 0;
        local_399 = 0;
        local_3a9 = 0;
        bVar6 = true;
        if (IVar13 == 0) {
          local_2b8 = objc_stub::objectForKeyedSubscript_(local_178,&cf_manureFactory);
          local_2b9 = 1;
          bVar6 = true;
          if (local_2b8 == 0) {
            local_2c8 = objc_stub::objectForKeyedSubscript_(local_180,&cf_signTaskInfo);
            local_2c9 = 1;
            bVar6 = true;
            if (local_2c8 == 0) {
              local_2d8 = objc_stub::objectForKeyedSubscript_(local_178,&cf_signTaskInfo);
              local_2d9 = 1;
              bVar6 = true;
              if (local_2d8 == 0) {
                local_2e8 = objc_stub::objectForKeyedSubscript_(local_180,&cf_balloonCooper);
                local_2e9 = 1;
                bVar6 = true;
                if (local_2e8 == 0) {
                  local_2f8 = objc_stub::objectForKeyedSubscript_(local_178,&cf_balloonCooper);
                  local_2f9 = 1;
                  bVar6 = true;
                  if (local_2f8 == 0) {
                    local_308 = objc_stub::objectForKeyedSubscript_
                                          (local_180,&cf_helpFarmChannelConfig);
                    local_309 = 1;
                    bVar6 = true;
                    if (local_308 == 0) {
                      local_318 = objc_stub::objectForKeyedSubscript_
                                            (local_178,&cf_helpFarmChannelConfig);
                      local_319 = 1;
                      bVar6 = true;
                      if (local_318 == 0) {
                        local_328 = objc_stub::objectForKeyedSubscript_
                                              (local_180,&cf_subplotsActivityList);
                        local_329 = 1;
                        bVar6 = true;
                        if (local_328 == 0) {
                          local_338 = objc_stub::objectForKeyedSubscript_
                                                (local_178,&cf_subplotsActivityList);
                          local_339 = 1;
                          bVar6 = true;
                          if (local_338 == 0) {
                            local_348 = objc_stub::objectForKeyedSubscript_
                                                  (local_180,&cf_indexDeliveryList);
                            local_349 = 1;
                            bVar6 = true;
                            if (local_348 == 0) {
                              local_358 = objc_stub::objectForKeyedSubscript_
                                                    (local_178,&cf_indexDeliveryList);
                              local_359 = 1;
                              bVar6 = true;
                              if (local_358 == 0) {
                                if ((local_29c & 1) == 0) {
                                  local_368 = objc_stub::farmBridge(local_170);
                                  local_369 = 1;
                                  bVar6 = false;
                                  if (local_368 != local_148) goto LAB_00035388;
                                }
                                local_378 = objc_stub::objectForKeyedSubscript_
                                                      (local_180,&cf_taskList);
                                local_379 = 1;
                                bVar6 = true;
                                if (local_378 == 0) {
                                  local_388 = objc_stub::objectForKeyedSubscript_
                                                        (local_178,&cf_taskList);
                                  local_389 = 1;
                                  bVar6 = true;
                                  if (local_388 == 0) {
                                    local_398 = objc_stub::objectForKeyedSubscript_
                                                          (local_180,&cf_limitedTimeChallenge);
                                    local_399 = 1;
                                    bVar6 = true;
                                    if (local_398 == 0) {
                                      local_3a8 = objc_stub::objectForKeyedSubscript_
                                                            (local_178,&cf_limitedTimeChallenge);
                                      local_3a9 = 1;
                                      bVar6 = local_3a8 != 0;
                                    }
                                  }
                                }
                              }
                            }
                          }
                        }
                      }
                    }
                  }
                }
              }
            }
          }
        }
LAB_00035388:
        if ((local_3a9 & 1) != 0) {
          (*(code *)PTR__objc_release_00124188)(local_3a8);
        }
        if ((local_399 & 1) != 0) {
          (*(code *)PTR__objc_release_00124188)(local_398);
        }
        if ((local_389 & 1) != 0) {
          (*(code *)PTR__objc_release_00124188)(local_388);
        }
        if ((local_379 & 1) != 0) {
          (*(code *)PTR__objc_release_00124188)(local_378);
        }
        if ((local_369 & 1) != 0) {
          (*(code *)PTR__objc_release_00124188)(local_368);
        }
        if ((local_359 & 1) != 0) {
          (*(code *)PTR__objc_release_00124188)(local_358);
        }
        if ((local_349 & 1) != 0) {
          (*(code *)PTR__objc_release_00124188)(local_348);
        }
        if ((local_339 & 1) != 0) {
          (*(code *)PTR__objc_release_00124188)(local_338);
        }
        if ((local_329 & 1) != 0) {
          (*(code *)PTR__objc_release_00124188)(local_328);
        }
        if ((local_319 & 1) != 0) {
          (*(code *)PTR__objc_release_00124188)(local_318);
        }
        if ((local_309 & 1) != 0) {
          (*(code *)PTR__objc_release_00124188)(local_308);
        }
        if ((local_2f9 & 1) != 0) {
          (*(code *)PTR__objc_release_00124188)(local_2f8);
        }
        if ((local_2e9 & 1) != 0) {
          (*(code *)PTR__objc_release_00124188)(local_2e8);
        }
        if ((local_2d9 & 1) != 0) {
          (*(code *)PTR__objc_release_00124188)(local_2d8);
        }
        if ((local_2c9 & 1) != 0) {
          (*(code *)PTR__objc_release_00124188)(local_2c8);
        }
        if ((local_2b9 & 1) != 0) {
          (*(code *)PTR__objc_release_00124188)(local_2b8);
        }
        (*(code *)PTR__objc_release_00124188)(IVar13);
        local_3b9 = '\0';
        local_2aa = bVar6;
        bVar7 = false;
        if ((local_29e & 1) == 0) {
          bVar7 = true;
          if (((local_29c & 1) == 0) && (bVar7 = true, !bVar6)) {
            local_3b8 = objc_stub::farmBridge(local_170);
            local_3b9 = '\x01';
            bVar7 = local_3b8 == local_148;
          }
        }
        local_29f = bVar7;
        if (local_3b9 != '\0') {
          (*(code *)PTR__objc_release_00124188)(local_3b8);
        }
        if ((local_29f & 1) == 0) {
          if ((local_29e & 1) != 0) {
            IVar14 = objc_stub::farmBridge(local_170);
            IVar13 = local_148;
            (*(code *)PTR__objc_release_00124188)();
            if (IVar14 == IVar13) {
              objc_stub::setFarmBridge_(local_170,0,0);
            }
          }
        }
        else {
          IVar14 = objc_stub::manorBridge(local_170);
          IVar13 = local_148;
          (*(code *)PTR__objc_release_00124188)();
          if (IVar14 == IVar13) {
            objc_stub::setManorBridge_(local_170,0,0);
          }
        }
      }
      else {
        IVar14 = objc_stub::manorBridge(local_170);
        IVar13 = local_148;
        (*(code *)PTR__objc_release_00124188)();
        if (IVar14 == IVar13) {
          objc_stub::setManorBridge_(local_170,0,0);
        }
        IVar14 = objc_stub::farmBridge(local_170);
        IVar13 = local_148;
        (*(code *)PTR__objc_release_00124188)();
        if (IVar14 == IVar13) {
          objc_stub::setFarmBridge_(local_170,0,0);
        }
        IVar14 = objc_stub::oceanBridge(local_170);
        IVar13 = local_148;
        (*(code *)PTR__objc_release_00124188)();
        if (IVar14 == IVar13) {
          objc_stub::setOceanBridge_(local_170,0,0);
        }
      }
      if ((((local_29d & 1) != 0) && (local_280 != 0)) &&
         (uVar11 = _isSelfForestHomeURL(local_280), (uVar11 & 1) != 0)) {
        IVar14 = objc_stub::jsBridge(local_170);
        IVar13 = local_148;
        (*(code *)PTR__objc_release_00124188)();
        if (IVar14 - IVar13 != 0) {
          objc_stub::setJsBridge_(local_170,IVar14 - IVar13,local_148);
          objc_stub::recordStage_(local_170,&cf_e);
        }
      }
      uVar11 = _objc_opt_respondsToSelector(local_148,PTR_s__doFlushMessageQueue_url__0013f460);
      if ((uVar11 & 1) != 0) {
        if ((local_29f & 1) != 0) {
          IVar13 = objc_stub::farmBridge(local_170);
          bVar6 = IVar13 != local_148;
          (*(code *)PTR__objc_release_00124188)();
          local_3ba = bVar6;
          if (bVar6) {
            objc_stub::setFarmBridge_(local_170,local_148);
            objc_stub::recordStage_(local_170,&cf_Q_W);
            IVar13 = objc_stub::enableAutoFarmTasks(local_170);
            if ((IVar13 & 1) != 0) {
              dVar15 = _dispatch_time(0,1000000000);
              puVar4 = PTR___dispatch_main_q_00124240;
              local_3e8 = PTR___NSConcreteStackBlock_00124210;
              local_3e0 = 0xc2000000;
              local_3dc = 0;
              local_3d8 = ___portTransformResponseData_block_invoke_2;
              local_3d0 = &___block_descriptor_40_e8_32s_e5_v8__0l;
              local_3c8 = (*(code *)PTR__objc_retain_00124190)(local_170);
              _dispatch_after(dVar15,puVar4,&local_3e8);
              (*(code *)PTR__objc_release_00124188)(puVar4);
              local_3c8 = 0;
            }
          }
          if (local_178 == 0) {
            local_8e0 = local_180;
          }
          else {
            local_8e0 = local_178;
          }
          objc_stub::handleFarmResponse_(local_170,local_8e0);
        }
        if (((local_29e & 1) != 0) &&
           (IVar13 = objc_stub::enableAutoManor(local_170), (IVar13 & 1) != 0)) {
          IVar13 = objc_stub::manorBridge(local_170);
          bVar6 = IVar13 != local_148;
          (*(code *)PTR__objc_release_00124188)();
          local_3e9 = bVar6;
          if (bVar6) {
            objc_stub::setManorBridge_(local_170,local_148);
            objc_stub::recordStage_(local_170,&cf__V);
            dVar15 = _dispatch_time(0,500000000);
            puVar4 = PTR___dispatch_main_q_00124240;
            local_418 = PTR___NSConcreteStackBlock_00124210;
            local_410 = 0xc2000000;
            local_40c = 0;
            local_408 = ___portTransformResponseData_block_invoke_3;
            local_400 = &___block_descriptor_40_e8_32s_e5_v8__0l;
            local_3f8 = (*(code *)PTR__objc_retain_00124190)(local_170);
            _dispatch_after(dVar15,puVar4,&local_418);
            (*(code *)PTR__objc_release_00124188)(puVar4);
            local_3f8 = 0;
          }
          if (local_178 == 0) {
            local_928 = local_180;
          }
          else {
            local_928 = local_178;
          }
          objc_stub::handleManorResponse_(local_170,local_928);
        }
        IVar13 = local_148;
        local_429 = 0;
        local_439 = 0;
        local_92c = 0;
        if ((local_29d & 1) == 0) {
          local_428 = objc_stub::jsBridge(local_170);
          local_429 = 1;
          local_92c = 0;
          if (IVar13 != local_428) {
            uVar11 = _isOceanURL(local_280);
            local_93c = 1;
            if ((uVar11 & 1) == 0) {
              local_940 = 0;
              if (local_280 != 0) {
                local_438 = objc_stub::absoluteString(local_280);
                local_439 = 1;
                IVar13 = objc_stub::containsString_(local_438,&cf_2021003115672468);
                local_940 = (uint)IVar13;
              }
              local_93c = local_940;
            }
            local_92c = local_93c;
          }
        }
        if ((local_439 & 1) != 0) {
          (*(code *)PTR__objc_release_00124188)(local_438);
        }
        if ((local_429 & 1) != 0) {
          (*(code *)PTR__objc_release_00124188)(local_428);
        }
        local_419 = (byte)local_92c & 1;
        local_449 = 0;
        local_459 = 0;
        local_948 = 0;
        if ((local_92c & 1) != 0) {
          local_448 = objc_stub::objectForKeyedSubscript_(local_180,&cf_antOceanTaskVOList);
          local_449 = 1;
          local_94c = 1;
          if (local_448 == 0) {
            IVar13 = objc_stub::objectForKeyedSubscript_(local_178,&cf_antOceanTaskVOList);
            local_459 = 1;
            local_458 = IVar13;
            uVar12 = _objc_opt_class(PTR__OBJC_CLASS___NSArray_001416f8);
            uVar11 = _objc_opt_isKindOfClass(IVar13,uVar12);
            local_94c = 1;
            if ((uVar11 & 1) == 0) {
              IVar13 = objc_stub::containsString_(_gLastRpcOperationType,&cf_antocean);
              local_94c = (uint)IVar13;
            }
          }
          local_948 = local_94c;
        }
        if ((local_459 & 1) != 0) {
          (*(code *)PTR__objc_release_00124188)(local_458);
        }
        if ((local_449 & 1) != 0) {
          (*(code *)PTR__objc_release_00124188)(local_448);
        }
        if ((local_948 & 1) != 0) {
          IVar14 = objc_stub::oceanBridge(local_170);
          IVar13 = local_148;
          (*(code *)PTR__objc_release_00124188)();
          if (IVar14 - IVar13 != 0) {
            objc_stub::setOceanBridge_(local_170,IVar14 - IVar13,local_148);
            objc_stub::recordStage_(local_170,&cf__yGYwmm);
          }
        }
        IVar13 = objc_stub::length(_gLastRpcOperationType);
        local_974 = 0;
        if (IVar13 != 0) {
          IVar13 = objc_stub::containsString_(_gLastRpcOperationType,&cf_monopoly);
          local_978 = 1;
          if ((IVar13 & 1) == 0) {
            IVar13 = objc_stub::containsString_(_gLastRpcOperationType,&cf_antisle);
            local_978 = 1;
            if ((IVar13 & 1) == 0) {
              IVar13 = objc_stub::containsString_(_gLastRpcOperationType,&cf_hsdwy);
              local_978 = (byte)IVar13;
            }
          }
          local_974 = local_978;
        }
        local_45a = local_974 & 1;
        IVar13 = objc_stub::objectForKeyedSubscript_(local_180,&cf_usingCreatureInfo);
        local_469 = 0;
        local_479 = 0;
        local_489 = 0;
        local_499 = 0;
        local_4a9 = 0;
        local_4b9 = 0;
        local_4c9 = 0;
        local_4d9 = 0;
        local_4e9 = 0;
        bVar6 = true;
        if (IVar13 == 0) {
          local_468 = objc_stub::objectForKeyedSubscript_(local_178,&cf_usingCreatureInfo);
          local_469 = 1;
          bVar6 = true;
          if (local_468 == 0) {
            local_478 = objc_stub::objectForKeyedSubscript_(local_180,&cf_creatureCode);
            local_479 = 1;
            bVar6 = true;
            if (local_478 == 0) {
              local_488 = objc_stub::objectForKeyedSubscript_(local_178,&cf_creatureCode);
              local_489 = 1;
              bVar6 = true;
              if (local_488 == 0) {
                local_498 = objc_stub::objectForKeyedSubscript_(local_180,&cf_monopoly);
                local_499 = 1;
                bVar6 = true;
                if (local_498 == 0) {
                  local_4a8 = objc_stub::objectForKeyedSubscript_(local_178,&cf_monopoly);
                  local_4a9 = 1;
                  bVar6 = true;
                  if (local_4a8 == 0) {
                    local_4b8 = objc_stub::objectForKeyedSubscript_(local_180,&cf_totalDiceCount);
                    local_4b9 = 1;
                    bVar6 = true;
                    if (local_4b8 == 0) {
                      local_4c8 = objc_stub::objectForKeyedSubscript_(local_178,&cf_totalDiceCount);
                      local_4c9 = 1;
                      bVar6 = true;
                      if (local_4c8 == 0) {
                        local_4d8 = objc_stub::objectForKeyedSubscript_(local_180,&cf_diceCount);
                        local_4d9 = 1;
                        bVar6 = true;
                        if (local_4d8 == 0) {
                          local_4e8 = objc_stub::objectForKeyedSubscript_(local_178,&cf_diceCount);
                          local_4e9 = 1;
                          bVar6 = local_4e8 != 0;
                        }
                      }
                    }
                  }
                }
              }
            }
          }
        }
        if ((local_4e9 & 1) != 0) {
          (*(code *)PTR__objc_release_00124188)(local_4e8);
        }
        if ((local_4d9 & 1) != 0) {
          (*(code *)PTR__objc_release_00124188)(local_4d8);
        }
        if ((local_4c9 & 1) != 0) {
          (*(code *)PTR__objc_release_00124188)(local_4c8);
        }
        if ((local_4b9 & 1) != 0) {
          (*(code *)PTR__objc_release_00124188)(local_4b8);
        }
        if ((local_4a9 & 1) != 0) {
          (*(code *)PTR__objc_release_00124188)(local_4a8);
        }
        if ((local_499 & 1) != 0) {
          (*(code *)PTR__objc_release_00124188)(local_498);
        }
        if ((local_489 & 1) != 0) {
          (*(code *)PTR__objc_release_00124188)(local_488);
        }
        if ((local_479 & 1) != 0) {
          (*(code *)PTR__objc_release_00124188)(local_478);
        }
        if ((local_469 & 1) != 0) {
          (*(code *)PTR__objc_release_00124188)(local_468);
        }
        (*(code *)PTR__objc_release_00124188)(IVar13);
        local_4f9 = 0;
        local_45b = bVar6;
        if (((local_45a & 1) != 0) || (bVar7 = false, bVar6)) {
          IVar14 = objc_stub::enableAutoPatrolNew(local_170);
          IVar13 = local_148;
          bVar7 = false;
          if ((IVar14 & 1) != 0) {
            local_4f8 = objc_stub::jsBridge(local_170);
            local_4f9 = 1;
            bVar7 = IVar13 != local_4f8;
          }
        }
        if ((local_4f9 & 1) != 0) {
          (*(code *)PTR__objc_release_00124188)(local_4f8);
        }
        if (bVar7) {
          IVar13 = objc_stub::monopolyBridge(local_170);
          bVar6 = IVar13 != local_148;
          (*(code *)PTR__objc_release_00124188)();
          local_4fa = bVar6;
          if (bVar6) {
            objc_stub::setMonopolyBridge_(local_170,local_148);
            objc_stub::recordStage_(local_170,&cf_eHrOb0W);
            dVar15 = _dispatch_time(0,300000000);
            puVar4 = PTR___dispatch_main_q_00124240;
            local_528 = PTR___NSConcreteStackBlock_00124210;
            local_520 = 0xc2000000;
            local_51c = 0;
            local_518 = ___portTransformResponseData_block_invoke_4;
            local_510 = &___block_descriptor_40_e8_32s_e5_v8__0l;
            local_508 = (*(code *)PTR__objc_retain_00124190)(local_170);
            _dispatch_after(dVar15,puVar4,&local_528);
            (*(code *)PTR__objc_release_00124188)(puVar4);
            local_508 = 0;
          }
        }
        IVar13 = objc_stub::objectForKeyedSubscript_(local_180,&cf_taskInfoList);
        uVar12 = _objc_opt_class(PTR__OBJC_CLASS___NSArray_001416f8);
        uVar11 = _objc_opt_isKindOfClass(IVar13,uVar12);
        local_539 = 0;
        local_549 = 0;
        local_559 = 0;
        if ((uVar11 & 1) == 0) {
          IVar14 = objc_stub::objectForKeyedSubscript_(local_178,&cf_taskInfoList);
          local_549 = 1;
          local_548 = IVar14;
          uVar12 = _objc_opt_class(PTR__OBJC_CLASS___NSArray_001416f8);
          uVar11 = _objc_opt_isKindOfClass(IVar14,uVar12);
          if ((uVar11 & 1) == 0) {
            local_9f0 = 0;
          }
          else {
            local_9f0 = objc_stub::objectForKeyedSubscript_(local_178,&cf_taskInfoList);
            local_559 = 1;
            local_558 = local_9f0;
          }
          local_9e0 = local_9f0;
        }
        else {
          local_9e0 = objc_stub::objectForKeyedSubscript_(local_180,&cf_taskInfoList);
          local_539 = 1;
          local_538 = local_9e0;
        }
        local_530 = (*(code *)PTR__objc_retain_00124190)(local_9e0);
        if ((local_559 & 1) != 0) {
          (*(code *)PTR__objc_release_00124188)(local_558);
        }
        if ((local_549 & 1) != 0) {
          (*(code *)PTR__objc_release_00124188)(local_548);
        }
        if ((local_539 & 1) != 0) {
          (*(code *)PTR__objc_release_00124188)(local_538);
        }
        (*(code *)PTR__objc_release_00124188)(IVar13);
        IVar13 = objc_stub::objectForKeyedSubscript_(local_180,&cf_forestTasksNew);
        local_569 = 0;
        local_579 = 0;
        local_589 = 0;
        local_599 = 0;
        local_5a9 = 0;
        bVar6 = true;
        if ((IVar13 == 0) && (bVar6 = true, local_530 == 0)) {
          local_568 = objc_stub::objectForKeyedSubscript_(local_180,&cf_drawAsset);
          local_569 = 1;
          bVar6 = true;
          if (local_568 == 0) {
            local_578 = objc_stub::objectForKeyedSubscript_(local_180,&cf_drawEntranceVO);
            local_579 = 1;
            bVar6 = true;
            if (local_578 == 0) {
              local_588 = objc_stub::objectForKeyedSubscript_(local_180,&cf_drawActivity);
              local_589 = 1;
              bVar6 = true;
              if (local_588 == 0) {
                local_598 = objc_stub::objectForKeyedSubscript_(local_180,&cf_drawPrize);
                local_599 = 1;
                bVar6 = true;
                if (local_598 == 0) {
                  local_5a8 = objc_stub::objectForKeyedSubscript_(local_180,&cf_drawPrizes);
                  local_5a9 = 1;
                  bVar6 = local_5a8 != 0;
                }
              }
            }
          }
        }
        if ((local_5a9 & 1) != 0) {
          (*(code *)PTR__objc_release_00124188)(local_5a8);
        }
        if ((local_599 & 1) != 0) {
          (*(code *)PTR__objc_release_00124188)(local_598);
        }
        if ((local_589 & 1) != 0) {
          (*(code *)PTR__objc_release_00124188)(local_588);
        }
        if ((local_579 & 1) != 0) {
          (*(code *)PTR__objc_release_00124188)(local_578);
        }
        if ((local_569 & 1) != 0) {
          (*(code *)PTR__objc_release_00124188)(local_568);
        }
        (*(code *)PTR__objc_release_00124188)(IVar13);
        if (bVar6) {
          IVar13 = objc_stub::monopolyBridge(local_170);
          bVar6 = IVar13 == local_148;
          (*(code *)PTR__objc_release_00124188)();
          local_5aa = bVar6;
          IVar14 = objc_stub::aiFishBridge(local_170);
          IVar13 = local_148;
          local_5b9 = 0;
          uVar8 = IVar14 == local_148;
          bVar6 = false;
          if ((bool)uVar8) {
            local_5b8 = objc_stub::jsBridge(local_170);
            bVar6 = IVar13 != local_5b8;
            local_5b9 = uVar8;
            (*(code *)PTR__objc_release_00124188)(local_5b8);
            uVar8 = local_5b9;
          }
          local_5b9 = uVar8;
          (*(code *)PTR__objc_release_00124188)(IVar14);
          local_5ab = bVar6;
          IVar13 = objc_stub::oceanBridge(local_170);
          bVar6 = IVar13 == local_148;
          (*(code *)PTR__objc_release_00124188)();
          local_5ba = bVar6;
          IVar13 = objc_stub::farmBridge(local_170);
          bVar6 = IVar13 == local_148;
          (*(code *)PTR__objc_release_00124188)();
          local_5bb = bVar6;
          IVar13 = objc_stub::lotteryBridge(local_170);
          bVar6 = IVar13 == local_148;
          (*(code *)PTR__objc_release_00124188)();
          local_5bc = bVar6;
          _memset(auStack_608,0,0x40);
          IVar13 = (*(code *)PTR__objc_retain_00124190)(local_530);
          local_a58 = objc_stub::countByEnumeratingWithState_objects_count_
                                (IVar13,auStack_608,auStack_128,0x10);
          if (local_a58 != 0) {
            lVar18 = *local_5f8;
            local_a60 = 0;
            do {
              do {
                if (*local_5f8 - lVar18 != 0) {
                  _objc_enumerationMutation(*local_5f8 - lVar18,IVar13);
                }
                IVar14 = *(ID *)(local_600 + local_a60 * 8);
                local_5c8 = IVar14;
                uVar12 = _objc_opt_class(PTR__OBJC_CLASS___NSDictionary_00141748);
                uVar11 = _objc_opt_isKindOfClass(IVar14,uVar12);
                if ((uVar11 & 1) != 0) {
                  IVar14 = objc_stub::objectForKeyedSubscript_(local_5c8,&cf_taskBaseInfo);
                  IVar16 = objc_stub::objectForKeyedSubscript_(IVar14,&cf_sceneCode);
                  (*(code *)PTR__objc_release_00124188)(IVar14);
                  IVar14 = objc_stub::containsString_(IVar16,&cf_MONOPOLY);
                  if (((IVar14 & 1) == 0) &&
                     (IVar14 = objc_stub::containsString_(IVar16,&cf_HSDWY), (IVar14 & 1) == 0)) {
                    IVar17 = objc_stub::containsString_(IVar16,&cf_AIFISH);
                    IVar14 = local_148;
                    if ((IVar17 & 1) == 0) {
                      IVar14 = objc_stub::containsString_(IVar16,&cf_OCEAN);
                      if ((IVar14 & 1) == 0) {
                        IVar14 = objc_stub::containsString_(IVar16,&cf_FARM);
                        if (((((IVar14 & 1) == 0) &&
                             (IVar14 = objc_stub::containsString_(IVar16,&cf_ORCHARD),
                             (IVar14 & 1) == 0)) &&
                            (IVar14 = objc_stub::isEqualToString_(IVar16,&cf_10021),
                            (IVar14 & 1) == 0)) &&
                           ((IVar14 = objc_stub::isEqualToString_(IVar16,&cf_3646),
                            (IVar14 & 1) == 0 &&
                            (IVar14 = objc_stub::hasPrefix_(IVar16,&cf_BABA_), (IVar14 & 1) == 0))))
                        {
                          IVar14 = objc_stub::containsString_(IVar16,&cf_DRAW);
                          if (((IVar14 & 1) != 0) ||
                             (IVar14 = objc_stub::containsString_(IVar16,&cf_LOTTERY),
                             (IVar14 & 1) != 0)) {
                            local_5bc = 1;
                          }
                        }
                        else if ((local_29e & 1) == 0) {
                          local_5bb = 1;
                        }
                      }
                      else {
                        local_5ba = 1;
                      }
                    }
                    else {
                      bVar6 = false;
                      if ((local_29d & 1) == 0) {
                        IVar16 = objc_stub::jsBridge(local_170);
                        bVar6 = IVar14 != IVar16;
                        (*(code *)PTR__objc_release_00124188)(IVar16);
                      }
                      if (bVar6) {
                        local_5ab = 1;
                      }
                    }
                  }
                  else {
                    local_5aa = 1;
                  }
                }
                local_a60 = local_a60 + 1;
              } while (local_a60 < local_a58);
              local_a58 = objc_stub::countByEnumeratingWithState_objects_count_
                                    (IVar13,auStack_608,auStack_128,0x10);
              local_a60 = 0;
            } while (local_a58 != 0);
          }
          (*(code *)PTR__objc_release_00124188)(IVar13);
          IVar13 = objc_stub::objectForKeyedSubscript_(local_180,&cf_drawAsset);
          bVar3 = false;
          bVar2 = false;
          bVar1 = false;
          bVar7 = false;
          bVar6 = true;
          if (IVar13 == 0) {
            local_628 = objc_stub::objectForKeyedSubscript_(local_180,&cf_drawEntranceVO);
            bVar3 = true;
            bVar6 = true;
            if (local_628 == 0) {
              local_638 = objc_stub::objectForKeyedSubscript_(local_180,&cf_drawActivity);
              bVar2 = true;
              bVar6 = true;
              if (local_638 == 0) {
                local_648 = objc_stub::objectForKeyedSubscript_(local_180,&cf_drawPrize);
                bVar1 = true;
                bVar6 = true;
                if (local_648 == 0) {
                  local_658 = objc_stub::objectForKeyedSubscript_(local_180,&cf_drawPrizes);
                  bVar7 = true;
                  bVar6 = local_658 != 0;
                }
              }
            }
          }
          if (bVar7) {
            (*(code *)PTR__objc_release_00124188)(local_658);
          }
          if (bVar1) {
            (*(code *)PTR__objc_release_00124188)(local_648);
          }
          if (bVar2) {
            (*(code *)PTR__objc_release_00124188)(local_638);
          }
          if (bVar3) {
            (*(code *)PTR__objc_release_00124188)(local_628);
          }
          (*(code *)PTR__objc_release_00124188)(IVar13);
          if (bVar6) {
            local_5bc = 1;
          }
          if ((local_5aa & 1) != 0) {
            IVar13 = objc_stub::monopolyBridge(local_170);
            bVar6 = IVar13 != local_148;
            (*(code *)PTR__objc_release_00124188)();
            objc_stub::setMonopolyBridge_(local_170,local_148);
            if (bVar6) {
              objc_stub::recordStage_(local_170,&cf_eHrOb0W);
            }
            objc_stub::setMonopolyDrawerOpened_(local_170,1);
          }
          IVar13 = local_148;
          bVar6 = false;
          bVar7 = false;
          if (((local_5ab & 1) != 0) && (bVar7 = false, (local_29d & 1) == 0)) {
            local_668 = objc_stub::jsBridge(local_170);
            bVar6 = true;
            bVar7 = IVar13 != local_668;
          }
          if (bVar6) {
            (*(code *)PTR__objc_release_00124188)(local_668);
          }
          if (bVar7) {
            objc_stub::setAiFishBridge_(local_170,local_148);
          }
          IVar13 = local_148;
          bVar6 = false;
          bVar7 = false;
          if (((local_5ba & 1) != 0) && (bVar7 = false, (local_29d & 1) == 0)) {
            local_678 = objc_stub::jsBridge(local_170);
            bVar6 = true;
            bVar7 = IVar13 != local_678;
          }
          if (bVar6) {
            (*(code *)PTR__objc_release_00124188)(local_678);
          }
          if (bVar7) {
            objc_stub::setOceanBridge_(local_170,local_148);
          }
          if ((((local_5bb & 1) != 0) && ((local_29e & 1) == 0)) && ((local_29d & 1) == 0)) {
            objc_stub::setFarmBridge_(local_170,local_148);
          }
          if ((local_5bc & 1) != 0) {
            objc_stub::setLotteryBridge_(local_170,local_148);
          }
          if (((((local_5aa & 1) == 0) && ((local_5ab & 1) == 0)) &&
              (((local_5ba & 1) == 0 && (((local_5bb & 1) == 0 && ((local_5bc & 1) == 0)))))) &&
             (((local_29e & 1) == 0 &&
              (((local_280 == 0 || (uVar11 = _isSelfForestHomeURL(local_280), (uVar11 & 1) != 0)) ||
               (uVar11 = _isRewardTaskURL(local_280), (uVar11 & 1) != 0)))))) {
            IVar14 = objc_stub::rewardTaskBridge(local_170);
            IVar13 = local_148;
            (*(code *)PTR__objc_release_00124188)();
            if (IVar14 - IVar13 != 0) {
              objc_stub::setRewardTaskBridge_(local_170,IVar14 - IVar13,local_148);
            }
          }
        }
        local_530 = 0;
      }
      if ((local_29e & 1) == 0) {
        objc_stub::matchFriendIdAndBubbles_(local_170,local_158);
      }
      IVar13 = objc_stub::enableAutoCollect(local_170);
      if ((((IVar13 & 1) != 0) &&
          (IVar13 = objc_stub::enableSelfCollect(local_170), (IVar13 & 1) != 0)) &&
         (uVar11 = _isMyHomeResponse(local_158,local_170), (uVar11 & 1) != 0)) {
        objc_stub::setLastPkInteractionTime_(local_170,0);
        dVar15 = _dispatch_time(0,700000000);
        puVar4 = PTR___dispatch_main_q_00124240;
        _dispatch_after(dVar15,PTR___dispatch_main_q_00124240,&___block_literal_global_2200);
        (*(code *)PTR__objc_release_00124188)(puVar4);
      }
      IVar13 = objc_stub::objectForKeyedSubscript_(local_178,&cf_responseId);
      if (IVar13 == 0) {
        local_b10 = objc_stub::objectForKeyedSubscript_(local_178,&cf_callbackId);
        local_690 = local_b10;
      }
      else {
        local_b10 = IVar13;
      }
      IVar14 = (*(code *)PTR__objc_retain_00124190)(local_b10);
      if (IVar13 == 0) {
        (*(code *)PTR__objc_release_00124188)(local_690);
      }
      (*(code *)PTR__objc_release_00124188)(IVar13);
      IVar13 = objc_stub::length(IVar14);
      if ((IVar13 == 0) ||
         (IVar13 = objc_stub::containsString_(IVar14,&cf_af_silent_), (IVar13 & 1) == 0)) {
        if (_originalTransformResponseData == (code *)0x0) {
          local_140 = (*(code *)PTR__objc_retain_00124190)(local_158);
        }
        else {
          local_140 = (*_originalTransformResponseData)(local_148,local_150,local_158);
        }
      }
      else {
        IVar13 = NSMutableDictionary::dictionary((ID)PTR__OBJC_CLASS___NSMutableDictionary_00141868)
        ;
        NSMutableDictionary::setObject_forKeyedSubscript_
                  (IVar13,&PTR__OBJC_CLASS___NSConstantIntegerNumber_00139a18,&cf_resultStatus);
        NSMutableDictionary::setObject_forKeyedSubscript_(IVar13,&cf_SUCCESS,&cf_resultCode);
        NSMutableDictionary::setObject_forKeyedSubscript_
                  (IVar13,PTR____kCFBooleanTrue_00124340,&cf_success);
        NSMutableDictionary::setObject_forKeyedSubscript_
                  (IVar13,&PTR__OBJC_CLASS___NSConstantDictionary_001396e0,&cf_resData);
        NSMutableDictionary::setObject_forKeyedSubscript_(IVar13,IVar14,&cf_responseId);
        if (_originalTransformResponseData == (code *)0x0) {
          local_140 = (*(code *)PTR__objc_retain_00124190)(IVar13);
        }
        else {
          local_140 = (*_originalTransformResponseData)(local_148,local_150,IVar13);
        }
      }
    }
    else {
      IVar13 = NSDate::date((ID)PTR__OBJC_CLASS___NSDate_00141768);
      NSDate::timeIntervalSince1970(IVar13);
      objc_stub::setLastPkInteractionTime_(local_170);
      (*(code *)PTR__objc_release_00124188)(IVar13);
      IVar14 = objc_stub::rewardTaskBridge(local_170);
      IVar13 = local_148;
      (*(code *)PTR__objc_release_00124188)();
      if (IVar14 == IVar13) {
        IVar13 = objc_stub::jsBridge(local_170,0);
        objc_stub::setRewardTaskBridge_(local_170);
        (*(code *)PTR__objc_release_00124188)(IVar13);
      }
      if (_originalTransformResponseData == (code *)0x0) {
        local_140 = (*(code *)PTR__objc_retain_00124190)(local_158);
      }
      else {
        local_140 = (*_originalTransformResponseData)(local_148,local_150,local_158);
      }
    }
    local_280 = 0;
  }
  else if (_originalTransformResponseData == (code *)0x0) {
    local_140 = (*(code *)PTR__objc_retain_00124190)(local_158);
  }
  else {
    local_140 = (*_originalTransformResponseData)(local_148,local_150,local_158);
  }
  local_180 = 0;
  local_178 = 0;
  local_170 = 0;
LAB_000377b0:
  local_164 = 1;
  local_160 = 0;
  local_158 = 0;
  local_148 = 0;
  if (*(long *)PTR____stack_chk_guard_00124230 - local_28 != 0) {
                    /* WARNING: Subroutine does not return */
    ___stack_chk_fail(*(long *)PTR____stack_chk_guard_00124230 - local_28);
  }
  return local_140;
}

