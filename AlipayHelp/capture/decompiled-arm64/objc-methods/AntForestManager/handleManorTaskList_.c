
/* WARNING: Function: _objc_storeStrong replaced with injection: _objc_store_fixup */
/* WARNING: Function: _objc_retainAutoreleasedReturnValue replaced with injection:
   _objc_retain_fixup */
/* WARNING: Function: _objc_retainAutoreleaseReturnValue replaced with injection: _objc_retain_fixup
    */
/* Function Stack Size: 0x18 bytes */

void AntForestManager::handleManorTaskList_(ID param_1,SEL param_2,ID param_3)

{
  undefined *puVar1;
  ulong uVar2;
  ID IVar3;
  undefined8 uVar4;
  cfstringStruct *pcVar5;
  ID IVar6;
  dispatch_time_t dVar7;
  long lVar8;
  ID IVar9;
  double extraout_d0;
  double extraout_d0_00;
  cfstringStruct *local_3e8;
  cfstringStruct *local_3d8;
  cfstringStruct *local_3c8;
  ID local_338;
  ID local_328;
  cfstringStruct *local_310;
  ID local_300;
  ID local_2f8;
  cfstringStruct *local_2e8;
  cfstringStruct *local_2d8;
  cfstringStruct *local_2c8;
  ulong local_298;
  ulong local_290;
  ID local_270;
  undefined *local_248;
  undefined4 local_240;
  undefined4 local_23c;
  code *local_238;
  undefined *local_230;
  undefined8 local_228;
  long local_220;
  undefined *local_218;
  undefined4 local_210;
  undefined4 local_20c;
  code *local_208;
  undefined *local_200;
  undefined8 local_1f8;
  undefined8 local_1f0;
  ID local_1e8;
  ID local_1e0;
  byte local_1d1;
  cfstringStruct *local_1d0;
  ID local_1c8;
  undefined *local_1c0;
  undefined4 local_1b8;
  undefined4 local_1b4;
  code *local_1b0;
  undefined *local_1a8;
  undefined8 local_1a0;
  ID local_198;
  undefined8 local_190;
  ID local_188;
  undefined8 local_178;
  byte local_169;
  ID local_168;
  ID local_160;
  ID local_158;
  ID local_150;
  ID local_148;
  ID local_140;
  ID local_138;
  undefined1 auStack_130 [8];
  long local_128;
  long *local_120;
  ID local_f0;
  ID local_e8;
  ID local_e0;
  long local_d8;
  int local_c4;
  ID local_c0;
  SEL local_b8;
  ID local_b0;
  undefined1 auStack_a8 [128];
  long local_28;
  
  local_28 = *(long *)PTR____stack_chk_guard_00124230;
  local_c0 = param_3;
  local_b8 = param_2;
  local_b0 = param_1;
  uVar2 = _isWithinTaskActiveHours();
  if ((uVar2 & 1) == 0) {
    local_c4 = 1;
  }
  else {
    IVar3 = objc_stub::enableAutoManor(local_b0);
    if (((IVar3 & 1) == 0) || (IVar3 = objc_stub::count(local_c0), IVar3 == 0)) {
      local_c4 = 1;
    }
    else {
      IVar3 = NSDate::date((ID)PTR__OBJC_CLASS___NSDate_00141768);
      NSDate::timeIntervalSince1970(IVar3);
      (*(code *)PTR__objc_release_00124188)(IVar3);
      if (4.0 <= extraout_d0 - _handleManorTaskList__lastProcessTime) {
        _handleManorTaskList__lastProcessTime = extraout_d0;
        _initDailyTaskCache();
        local_d8 = 0;
        local_e0 = objc_stub::lastManorFoodStock(local_b0);
        IVar3 = objc_stub::lastManorFoodStockLimit(local_b0);
        if ((long)IVar3 < 1) {
          local_270 = 0x708;
        }
        else {
          local_270 = objc_stub::lastManorFoodStockLimit(local_b0,IVar3);
        }
        local_e8 = local_270;
        _memset(auStack_130,0,0x40);
        IVar3 = (*(code *)PTR__objc_retain_00124190)(local_c0);
        local_290 = objc_stub::countByEnumeratingWithState_objects_count_
                              (IVar3,auStack_130,auStack_a8,0x10);
        if (local_290 != 0) {
          lVar8 = *local_120;
          local_298 = 0;
          do {
            do {
              if (*local_120 - lVar8 != 0) {
                _objc_enumerationMutation(*local_120 - lVar8,IVar3);
              }
              IVar9 = *(ID *)(local_128 + local_298 * 8);
              local_f0 = IVar9;
              uVar4 = _objc_opt_class(PTR__OBJC_CLASS___NSDictionary_00141748);
              uVar2 = _objc_opt_isKindOfClass(IVar9,uVar4);
              if ((uVar2 & 1) != 0) {
                pcVar5 = (cfstringStruct *)objc_stub::objectForKeyedSubscript_(local_f0,&cf_bizKey);
                if (pcVar5 == (cfstringStruct *)0x0) {
                  local_2c8 = &cf___;
                }
                else {
                  local_2c8 = pcVar5;
                }
                local_138 = (*(code *)PTR__objc_retain_00124190)(local_2c8);
                (*(code *)PTR__objc_release_00124188)(pcVar5);
                pcVar5 = (cfstringStruct *)objc_stub::objectForKeyedSubscript_(local_f0,&cf_taskId);
                if (pcVar5 == (cfstringStruct *)0x0) {
                  local_2d8 = &cf___;
                }
                else {
                  local_2d8 = pcVar5;
                }
                local_140 = (*(code *)PTR__objc_retain_00124190)(local_2d8);
                (*(code *)PTR__objc_release_00124188)(pcVar5);
                pcVar5 = (cfstringStruct *)
                         objc_stub::objectForKeyedSubscript_(local_f0,&cf_taskStatus);
                if (pcVar5 == (cfstringStruct *)0x0) {
                  local_2e8 = &cf___;
                }
                else {
                  local_2e8 = pcVar5;
                }
                local_148 = (*(code *)PTR__objc_retain_00124190)(local_2e8);
                (*(code *)PTR__objc_release_00124188)(pcVar5);
                IVar9 = objc_stub::objectForKeyedSubscript_(local_f0,&cf_title);
                if (IVar9 == 0) {
                  IVar6 = objc_stub::length(local_138);
                  if (IVar6 == 0) {
                    local_300 = local_140;
                  }
                  else {
                    local_300 = local_138;
                  }
                  local_2f8 = local_300;
                }
                else {
                  local_2f8 = IVar9;
                }
                local_150 = (*(code *)PTR__objc_retain_00124190)(local_2f8);
                (*(code *)PTR__objc_release_00124188)(IVar9);
                pcVar5 = (cfstringStruct *)
                         objc_stub::objectForKeyedSubscript_(local_f0,&cf_taskMode);
                if (pcVar5 == (cfstringStruct *)0x0) {
                  local_310 = &cf___;
                }
                else {
                  local_310 = pcVar5;
                }
                local_158 = (*(code *)PTR__objc_retain_00124190)(local_310);
                (*(code *)PTR__objc_release_00124188)(pcVar5);
                IVar9 = objc_stub::objectForKeyedSubscript_(local_f0,&cf_awardCount);
                local_328 = objc_stub::integerValue(IVar9);
                local_169 = 0;
                if (local_328 == 0) {
                  local_168 = objc_stub::objectForKeyedSubscript_(local_f0,&cf_canReceiveAwardCount)
                  ;
                  local_169 = 1;
                  local_338 = objc_stub::integerValue(local_168);
                  if (local_338 == 0) {
                    local_338 = 0x5a;
                  }
                  local_328 = local_338;
                }
                if ((local_169 & 1) != 0) {
                  (*(code *)PTR__objc_release_00124188)(local_168);
                }
                (*(code *)PTR__objc_release_00124188)(IVar9);
                local_160 = local_328;
                IVar9 = objc_stub::isEqualToString_(local_148,&cf_RECEIVED);
                if ((IVar9 & 1) == 0) {
                  IVar9 = objc_stub::isEqualToString_(local_148,&cf_FINISHED);
                  if ((IVar9 & 1) == 0) {
                    IVar9 = objc_stub::isEqualToString_(local_148,&cf_TODO);
                    if ((IVar9 & 1) == 0) {
LAB_00095b34:
                      local_c4 = 0;
                    }
                    else {
                      IVar9 = objc_stub::isEqualToString_(local_138,&cf_ANSWER);
                      if ((IVar9 & 1) == 0) {
                        pcVar5 = (cfstringStruct *)
                                 objc_stub::objectForKeyedSubscript_(local_f0,&cf_desc);
                        local_1d1 = 0;
                        if (pcVar5 == (cfstringStruct *)0x0) {
                          local_1d0 = (cfstringStruct *)
                                      objc_stub::objectForKeyedSubscript_(local_f0,&cf_taskDesc);
                          local_1d1 = 1;
                          if (local_1d0 == (cfstringStruct *)0x0) {
                            local_3d8 = &cf___;
                          }
                          else {
                            local_3d8 = local_1d0;
                          }
                          local_3c8 = local_3d8;
                        }
                        else {
                          local_3c8 = pcVar5;
                        }
                        local_1c8 = (*(code *)PTR__objc_retain_00124190)(local_3c8);
                        if ((local_1d1 & 1) != 0) {
                          (*(code *)PTR__objc_release_00124188)(local_1d0);
                        }
                        (*(code *)PTR__objc_release_00124188)(pcVar5);
                        pcVar5 = (cfstringStruct *)
                                 objc_stub::objectForKeyedSubscript_
                                           (local_f0,&cf_categorizationSecondLevel);
                        if (pcVar5 == (cfstringStruct *)0x0) {
                          local_3e8 = &cf___;
                        }
                        else {
                          local_3e8 = pcVar5;
                        }
                        local_1e0 = (*(code *)PTR__objc_retain_00124190)(local_3e8);
                        (*(code *)PTR__objc_release_00124188)(pcVar5);
                        IVar9 = objc_stub::isEqualToString_(local_1e0,&cf_Public_Welfare_Behavior);
                        if ((((((((IVar9 & 1) == 0) &&
                                (IVar9 = objc_stub::containsString_(local_138,&cf_DONATE),
                                (IVar9 & 1) == 0)) &&
                               (IVar9 = objc_stub::containsString_(local_138,&cf_DONATION),
                               (IVar9 & 1) == 0)) &&
                              ((IVar9 = objc_stub::containsString_(local_138,&cf_PAY),
                               (IVar9 & 1) == 0 &&
                               (IVar9 = objc_stub::containsString_(local_138,&cf_PURCHASE),
                               (IVar9 & 1) == 0)))) &&
                             ((IVar9 = objc_stub::containsString_(local_138,&cf_ZhangDanTZ),
                              (IVar9 & 1) == 0 &&
                              ((IVar9 = objc_stub::containsString_(local_150,&cf_O_uaS),
                               (IVar9 & 1) == 0 &&
                               (IVar9 = objc_stub::isEqualToString_(local_138,&cf_JINGTAN_FEED_FISH)
                               , (IVar9 & 1) == 0)))))) &&
                            (IVar9 = objc_stub::containsString_(local_1c8,&cf_Pc), (IVar9 & 1) == 0)
                            ) && (((IVar9 = objc_stub::containsString_(local_1c8,&cf_N>k),
                                   (IVar9 & 1) == 0 &&
                                   (IVar9 = objc_stub::containsString_(local_1c8,&cf__eN),
                                   (IVar9 & 1) == 0)) &&
                                  (IVar9 = objc_stub::containsString_(local_1c8,&cf__N),
                                  (IVar9 & 1) == 0)))) {
                          IVar9 = objc_stub::isEqualToString_(local_1e0,&cf_Game);
                          if (((IVar9 & 1) == 0) &&
                             (IVar9 = objc_stub::isEqualToString_(local_1e0,&cf_Game_Charge),
                             (IVar9 & 1) == 0)) {
                            IVar9 = objc_stub::isEqualToString_(local_158,&cf_VIEW);
                            if (((IVar9 & 1) != 0) ||
                               (IVar9 = objc_stub::isEqualToString_(local_158,&cf_TRIGGER),
                               (IVar9 & 1) != 0)) {
                              local_1e8 = NSString::stringWithFormat_
                                                    ((ID)PTR__OBJC_CLASS___NSString_001416d0,
                                                     &cf_ANTFARM_FOOD_TASK___);
                              IVar9 = objc_stub::containsObject_(_gDailyCompletedTasks,local_1e8);
                              if ((IVar9 & 1) == 0) {
                                objc_stub::addObject_(_gDailyCompletedTasks,local_1e8);
                                _saveDailyTaskCache();
                                IVar9 = local_b0;
                                IVar6 = NSString::stringWithFormat_
                                                  ((ID)PTR__OBJC_CLASS___NSString_001416d0,
                                                   &cf__Vck_W_bOmNR_);
                                objc_stub::recordStage_(IVar9);
                                (*(code *)PTR__objc_release_00124188)(IVar6);
                                dVar7 = _dispatch_time(0,local_d8 * 350000000);
                                puVar1 = PTR___dispatch_main_q_00124240;
                                local_218 = PTR___NSConcreteStackBlock_00124210;
                                local_210 = 0xc2000000;
                                local_20c = 0;
                                local_208 = 
                                ___40__AntForestManager_handleManorTaskList___block_invoke_2;
                                local_200 = &___block_descriptor_48_e8_32s40s_e5_v8__0l;
                                local_1f8 = (*(code *)PTR__objc_retain_00124190)(local_b0);
                                local_1f0 = (*(code *)PTR__objc_retain_00124190)(local_138);
                                _dispatch_after(dVar7,puVar1,&local_218);
                                (*(code *)PTR__objc_release_00124188)(puVar1);
                                local_d8 = local_d8 + 1;
                                local_1f0 = 0;
                                local_1f8 = 0;
                              }
                              local_1e8 = 0;
                            }
                            local_c4 = 0;
                          }
                          else {
                            local_c4 = 3;
                          }
                        }
                        else {
                          local_c4 = 3;
                        }
                        local_1e0 = 0;
                        local_1c8 = 0;
                        if (local_c4 == 0) goto LAB_00095b34;
                      }
                      else {
                        local_190 = _getCurrentDateString();
                        IVar9 = NSUserDefaults::standardUserDefaults
                                          ((ID)PTR__OBJC_CLASS___NSUserDefaults_001416c8);
                        local_198 = NSUserDefaults::stringForKey_(IVar9,&cf_lastManorAnswerDate);
                        (*(code *)PTR__objc_release_00124188)(IVar9);
                        IVar9 = objc_stub::isEqualToString_(local_198,local_190);
                        if ((IVar9 & 1) == 0) {
                          dVar7 = _dispatch_time(0,1000000000);
                          puVar1 = PTR___dispatch_main_q_00124240;
                          local_1c0 = PTR___NSConcreteStackBlock_00124210;
                          local_1b8 = 0xc2000000;
                          local_1b4 = 0;
                          local_1b0 = ___40__AntForestManager_handleManorTaskList___block_invoke;
                          local_1a8 = &___block_descriptor_40_e8_32s_e5_v8__0l;
                          local_1a0 = (*(code *)PTR__objc_retain_00124190)(local_b0);
                          _dispatch_after(dVar7,puVar1,&local_1c0);
                          (*(code *)PTR__objc_release_00124188)(puVar1);
                          local_1a0 = 0;
                        }
                        local_c4 = 3;
                        local_198 = 0;
                        local_190 = 0;
                      }
                    }
                  }
                  else {
                    IVar9 = objc_stub::length(local_140);
                    if (IVar9 != 0) {
                      if ((((long)local_e8 <= (long)local_e0) && (0 < (long)local_e8)) ||
                         ((0 < (long)local_e8 && ((long)local_e8 < (long)(local_e0 + local_160)))))
                      {
                        IVar9 = NSDate::date((ID)PTR__OBJC_CLASS___NSDate_00141768);
                        NSDate::timeIntervalSince1970(IVar9);
                        (*(code *)PTR__objc_release_00124188)(IVar9);
                        IVar9 = local_b0;
                        if (60.0 < extraout_d0_00 - _handleManorTaskList__lastFullLogTime) {
                          _handleManorTaskList__lastFullLogTime = extraout_d0_00;
                          IVar6 = NSString::stringWithFormat_
                                            ((ID)PTR__OBJC_CLASS___NSString_001416d0,
                                             &cf__VreS_nb_nQS_MR);
                          objc_stub::recordStage_(IVar9);
                          (*(code *)PTR__objc_release_00124188)(IVar6);
                        }
                        local_c4 = 3;
                        goto LAB_00095b3c;
                      }
                      local_188 = NSString::stringWithFormat_
                                            ((ID)PTR__OBJC_CLASS___NSString_001416d0,
                                             &cf_ANTFARM_CLAIM_TASK___);
                      IVar9 = objc_stub::containsObject_(_gDailyCompletedTasks,local_188);
                      if ((IVar9 & 1) == 0) {
                        objc_stub::addObject_(_gDailyCompletedTasks,local_188);
                        _saveDailyTaskCache();
                        local_e0 = local_e0 + local_160;
                        objc_stub::setLastManorFoodStock_(local_b0,local_e0);
                        IVar9 = local_b0;
                        IVar6 = NSString::stringWithFormat_
                                          ((ID)PTR__OBJC_CLASS___NSString_001416d0,&cf__VSs__bNR_);
                        objc_stub::recordStage_(IVar9);
                        (*(code *)PTR__objc_release_00124188)(IVar6);
                        objc_stub::receiveManorFarmTaskAwardWithTaskId_title_
                                  (local_b0,local_140,local_150);
                      }
                      local_188 = 0;
                    }
                    local_c4 = 3;
                  }
                }
                else {
                  IVar9 = objc_stub::isEqualToString_(local_138,&cf_ANSWER);
                  if ((IVar9 & 1) != 0) {
                    local_178 = _getCurrentDateString();
                    IVar9 = NSUserDefaults::standardUserDefaults
                                      ((ID)PTR__OBJC_CLASS___NSUserDefaults_001416c8);
                    NSUserDefaults::setObject_forKey_(IVar9,local_178,&cf_lastManorAnswerDate);
                    (*(code *)PTR__objc_release_00124188)(IVar9);
                    local_178 = 0;
                  }
                  local_c4 = 3;
                }
LAB_00095b3c:
                local_158 = 0;
                local_150 = 0;
                local_148 = 0;
                local_140 = 0;
                local_138 = 0;
              }
              local_298 = local_298 + 1;
            } while (local_298 < local_290);
            local_290 = objc_stub::countByEnumeratingWithState_objects_count_
                                  (IVar3,auStack_130,auStack_a8,0x10);
            local_298 = 0;
          } while (local_290 != 0);
        }
        (*(code *)PTR__objc_release_00124188)(IVar3);
        if (0 < local_d8) {
          local_220 = (local_d8 * 0x15e + 0x9c4) * 1000000;
          dVar7 = _dispatch_time(0,local_220);
          puVar1 = PTR___dispatch_main_q_00124240;
          local_248 = PTR___NSConcreteStackBlock_00124210;
          local_240 = 0xc2000000;
          local_23c = 0;
          local_238 = ___40__AntForestManager_handleManorTaskList___block_invoke_3;
          local_230 = &___block_descriptor_40_e8_32s_e5_v8__0l;
          local_228 = (*(code *)PTR__objc_retain_00124190)(local_b0);
          _dispatch_after(dVar7,puVar1,&local_248);
          (*(code *)PTR__objc_release_00124188)(puVar1);
          local_228 = 0;
        }
        local_c4 = 0;
      }
      else {
        local_c4 = 1;
      }
    }
  }
  local_c0 = 0;
  if (*(long *)PTR____stack_chk_guard_00124230 - local_28 != 0) {
                    /* WARNING: Subroutine does not return */
    ___stack_chk_fail(*(long *)PTR____stack_chk_guard_00124230 - local_28);
  }
  return;
}

