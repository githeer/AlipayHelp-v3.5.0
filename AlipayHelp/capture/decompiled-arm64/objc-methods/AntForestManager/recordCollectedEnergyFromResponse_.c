
/* WARNING: Function: _objc_storeStrong replaced with injection: _objc_store_fixup */
/* WARNING: Function: _objc_retainAutoreleasedReturnValue replaced with injection:
   _objc_retain_fixup */
/* Function Stack Size: 0x18 bytes */

void AntForestManager::recordCollectedEnergyFromResponse_(ID param_1,SEL param_2,ID param_3)

{
  bool bVar1;
  byte bVar2;
  undefined *puVar3;
  uint uVar4;
  undefined8 uVar5;
  ID IVar6;
  ID IVar7;
  cfstringStruct *pcVar8;
  ID IVar9;
  dispatch_time_t dVar10;
  long lVar11;
  undefined8 uVar12;
  ID local_7b8;
  ID local_790;
  cfstringStruct *local_768;
  ID local_750;
  ID local_718;
  ID local_6e8;
  cfstringStruct *local_560;
  cfstringStruct *local_528;
  cfstringStruct *local_500;
  cfstringStruct *local_4e8;
  uint local_45c;
  ulong local_3f8;
  ulong local_3f0;
  byte local_370;
  ID local_310;
  undefined *local_2c0;
  undefined4 local_2b8;
  undefined4 local_2b4;
  code *local_2b0;
  undefined *local_2a8;
  undefined8 local_2a0;
  undefined8 local_298;
  byte local_28a;
  byte local_289;
  ID local_288;
  byte local_279;
  ID local_278;
  byte local_269;
  ID local_268;
  undefined8 local_260;
  bool local_251;
  cfstringStruct *local_250;
  bool local_241;
  ID local_240;
  bool local_231;
  ID local_230;
  ID local_228;
  bool local_219;
  ID local_218;
  byte local_209;
  ID local_208;
  ID local_200;
  cfstringStruct *local_1f8;
  byte local_1e9;
  ID local_1e8;
  ID local_1d0;
  byte local_1c1;
  ID local_1c0;
  ID local_1b8;
  bool local_1a9;
  cfstringStruct *local_1a8;
  byte local_199;
  ID local_198;
  ID local_190;
  byte local_181;
  cfstringStruct *local_180;
  ID local_178;
  ID local_170;
  byte local_161;
  ID local_160;
  byte local_151;
  ID local_150;
  undefined1 auStack_148 [8];
  long local_140;
  long *local_138;
  undefined8 local_108;
  ID local_100;
  ID local_f8;
  ID local_f0;
  byte local_e1;
  ID local_e0;
  ID local_d8;
  ID local_d0;
  undefined4 local_c4;
  ID local_c0;
  SEL local_b8;
  ID local_b0;
  undefined1 auStack_a8 [128];
  long local_28;
  
  local_28 = *(long *)PTR____stack_chk_guard_00124230;
  local_c0 = param_3;
  local_b8 = param_2;
  local_b0 = param_1;
  uVar5 = _objc_opt_class(PTR__OBJC_CLASS___NSDictionary_00141748);
  uVar4 = _objc_opt_isKindOfClass(param_3,uVar5);
  IVar6 = local_c0;
  if ((uVar4 & 1) == 0) {
    uVar5 = _objc_opt_class(PTR__OBJC_CLASS___NSArray_001416f8);
    uVar4 = _objc_opt_isKindOfClass(IVar6,uVar5);
    if ((uVar4 & 1) == 0) {
      local_c4 = 1;
      goto LAB_000b291c;
    }
  }
  IVar6 = local_c0;
  uVar5 = _objc_opt_class(PTR__OBJC_CLASS___NSDictionary_00141748);
  uVar4 = _objc_opt_isKindOfClass(IVar6,uVar5);
  if ((uVar4 & 1) == 0) {
    local_310 = 0;
  }
  else {
    local_310 = local_c0;
  }
  local_d0 = (*(code *)PTR__objc_retain_00124190)(local_310);
  puVar3 = PTR__OBJC_CLASS___NSString_001416d0;
  IVar6 = objc_stub::objectForKeyedSubscript_(local_d0,&cf_operationType);
  local_d8 = NSString::stringWithFormat_((ID)puVar3,&cf___);
  (*(code *)PTR__objc_release_00124188)(IVar6);
  puVar3 = PTR__OBJC_CLASS___NSString_001416d0;
  IVar6 = objc_stub::objectForKeyedSubscript_(local_d0,&cf_handlerName);
  local_e0 = NSString::stringWithFormat_((ID)puVar3,&cf___);
  (*(code *)PTR__objc_release_00124188)(IVar6);
  IVar6 = objc_stub::containsString_(local_d8,&cf_collect);
  local_370 = 1;
  if ((IVar6 & 1) == 0) {
    IVar6 = objc_stub::containsString_(local_d8,&cf_settlement);
    local_370 = 1;
    if ((IVar6 & 1) == 0) {
      IVar6 = objc_stub::containsString_(local_d8,&cf_revive);
      local_370 = 1;
      if ((IVar6 & 1) == 0) {
        IVar6 = objc_stub::containsString_(local_e0,&cf_collect);
        local_370 = 1;
        if ((IVar6 & 1) == 0) {
          IVar6 = objc_stub::containsString_(local_e0,&cf_settlement);
          local_370 = (byte)IVar6;
        }
      }
    }
  }
  local_e1 = local_370 & 1;
  if (((local_d0 == 0) || (IVar6 = objc_stub::length(local_d8), IVar6 == 0)) ||
     ((local_e1 & 1) != 0)) {
    local_f0 = NSMutableArray::arrayWithObject_
                         ((ID)PTR__OBJC_CLASS___NSMutableArray_00141730,local_c0);
    while (IVar6 = objc_stub::count(local_f0), IVar6 != 0) {
      local_f8 = objc_stub::lastObject(local_f0);
      objc_stub::removeLastObject(local_f0);
      IVar6 = local_f8;
      uVar5 = _objc_opt_class(PTR__OBJC_CLASS___NSArray_001416f8);
      uVar4 = _objc_opt_isKindOfClass(IVar6,uVar5);
      IVar6 = local_f8;
      if ((uVar4 & 1) == 0) {
        uVar5 = _objc_opt_class(PTR__OBJC_CLASS___NSDictionary_00141748);
        uVar4 = _objc_opt_isKindOfClass(IVar6,uVar5);
        if ((uVar4 & 1) == 0) {
          local_c4 = 2;
        }
        else {
          local_100 = (*(code *)PTR__objc_retain_00124190)(local_f8);
          _memset(auStack_148,0,0x40);
          IVar6 = objc_stub::allValues(local_100);
          local_3f0 = objc_stub::countByEnumeratingWithState_objects_count_
                                (IVar6,auStack_148,auStack_a8,0x10);
          if (local_3f0 != 0) {
            lVar11 = *local_138;
            local_3f8 = 0;
            do {
              do {
                if (*local_138 - lVar11 != 0) {
                  _objc_enumerationMutation(*local_138 - lVar11,IVar6);
                }
                uVar12 = *(undefined8 *)(local_140 + local_3f8 * 8);
                local_108 = uVar12;
                uVar5 = _objc_opt_class(PTR__OBJC_CLASS___NSDictionary_00141748);
                uVar4 = _objc_opt_isKindOfClass(uVar12,uVar5);
                uVar5 = local_108;
                if ((uVar4 & 1) == 0) {
                  uVar12 = _objc_opt_class(PTR__OBJC_CLASS___NSArray_001416f8);
                  uVar4 = _objc_opt_isKindOfClass(uVar5,uVar12);
                  if ((uVar4 & 1) != 0) goto LAB_000b1070;
                }
                else {
LAB_000b1070:
                  objc_stub::addObject_(local_f0,local_108);
                }
                local_3f8 = local_3f8 + 1;
              } while (local_3f8 < local_3f0);
              local_3f0 = objc_stub::countByEnumeratingWithState_objects_count_
                                    (IVar6,auStack_148,auStack_a8,0x10);
              local_3f8 = 0;
            } while (local_3f0 != 0);
          }
          (*(code *)PTR__objc_release_00124188)(IVar6);
          local_150 = objc_stub::objectForKeyedSubscript_(local_100,&cf_collectedEnergy);
          local_151 = 0;
          if ((local_150 == 0) || (IVar6 = objc_stub::integerValue(local_150), (long)IVar6 < 1)) {
            local_161 = 0;
            local_45c = 0;
            if ((local_e1 & 1) != 0) {
              local_160 = objc_stub::objectForKeyedSubscript_(local_100,&cf_energy);
              local_161 = 1;
              local_45c = _objc_opt_respondsToSelector(local_160,PTR_s_integerValue_0013fd28);
            }
            if ((local_161 & 1) != 0) {
              (*(code *)PTR__objc_release_00124188)(local_160);
            }
            if ((local_45c & 1) != 0) {
              IVar6 = objc_stub::objectForKeyedSubscript_(local_100,&cf_energy);
              IVar7 = objc_stub::integerValue(IVar6);
              (*(code *)PTR__objc_release_00124188)(IVar6);
              local_170 = IVar7;
              if ((0 < (long)IVar7) && ((long)IVar7 < 0x7d1)) {
                IVar7 = NSNumber::numberWithInteger_((ID)PTR__OBJC_CLASS___NSNumber_001417d0,IVar7);
                IVar6 = local_150;
                local_150 = IVar7;
                (*(code *)PTR__objc_release_00124188)(IVar6);
                local_151 = 1;
              }
            }
          }
          if ((local_150 == 0) || (IVar6 = objc_stub::integerValue(local_150), (long)IVar6 < 1)) {
LAB_000b1350:
            local_c4 = 2;
          }
          else {
            IVar6 = objc_stub::integerValue(local_150,IVar6);
            if (IVar6 - 2000 != 0 && 1999 < (long)IVar6) goto LAB_000b1350;
            IVar6 = objc_stub::objectForKeyedSubscript_(local_100,IVar6 - 2000,&cf_id);
            bVar2 = 0;
            if (IVar6 == 0) {
              bVar2 = local_151 ^ 1;
            }
            (*(code *)PTR__objc_release_00124188)(IVar6);
            if ((bVar2 & 1) == 0) {
              IVar6 = objc_stub::objectForKeyedSubscript_(local_100,&cf_userId);
              pcVar8 = (cfstringStruct *)objc_stub::description(IVar6);
              local_181 = 0;
              if (pcVar8 == (cfstringStruct *)0x0) {
                local_180 = (cfstringStruct *)objc_stub::myUserId(local_b0);
                local_181 = 1;
                if (local_180 == (cfstringStruct *)0x0) {
                  local_500 = &cf___;
                }
                else {
                  local_500 = local_180;
                }
                local_4e8 = local_500;
              }
              else {
                local_4e8 = pcVar8;
              }
              local_178 = (*(code *)PTR__objc_retain_00124190)(local_4e8);
              if ((local_181 & 1) != 0) {
                (*(code *)PTR__objc_release_00124188)(local_180);
              }
              (*(code *)PTR__objc_release_00124188)(pcVar8);
              (*(code *)PTR__objc_release_00124188)(IVar6);
              IVar6 = objc_stub::objectForKeyedSubscript_(local_100,&cf_id);
              pcVar8 = (cfstringStruct *)objc_stub::description(IVar6);
              puVar3 = PTR__OBJC_CLASS___NSString_001416d0;
              local_199 = 0;
              local_1a9 = false;
              if (pcVar8 == (cfstringStruct *)0x0) {
                bVar1 = (local_151 & 1) == 0;
                if (bVar1) {
                  local_560 = &cf___;
                }
                else {
                  local_198 = NSDate::date((ID)PTR__OBJC_CLASS___NSDate_00141768);
                  local_199 = 1;
                  NSDate::timeIntervalSince1970(local_198);
                  objc_stub::integerValue(local_150);
                  local_560 = (cfstringStruct *)
                              NSString::stringWithFormat_((ID)puVar3,&cf_SETTLE__ld__ld);
                  local_1a8 = local_560;
                }
                local_1a9 = !bVar1;
                local_528 = local_560;
              }
              else {
                local_528 = pcVar8;
              }
              local_190 = (*(code *)PTR__objc_retain_00124190)(local_528);
              if ((local_1a9 & 1U) != 0) {
                (*(code *)PTR__objc_release_00124188)(local_1a8);
              }
              if ((local_199 & 1) != 0) {
                (*(code *)PTR__objc_release_00124188)(local_198);
              }
              (*(code *)PTR__objc_release_00124188)(pcVar8);
              (*(code *)PTR__objc_release_00124188)(IVar6);
              puVar3 = PTR__OBJC_CLASS___NSString_001416d0;
              IVar6 = objc_stub::objectForKeyedSubscript_(local_d0,&cf_responseId);
              local_1c1 = 0;
              if (IVar6 == 0) {
                local_1c0 = objc_stub::objectForKeyedSubscript_(local_d0,&cf_callbackId);
              }
              local_1c1 = IVar6 == 0;
              local_1b8 = NSString::stringWithFormat_((ID)puVar3,&cf___);
              if ((local_1c1 & 1) != 0) {
                (*(code *)PTR__objc_release_00124188)(local_1c0);
              }
              (*(code *)PTR__objc_release_00124188)(IVar6);
              local_1d0 = 0;
              IVar6 = objc_stub::length(local_1b8);
              puVar3 = PTR__OBJC_CLASS___NSString_001416d0;
              if (IVar6 == 0) {
                objc_stub::integerValue(local_150);
                IVar7 = NSString::stringWithFormat_((ID)puVar3,&cf________ld);
                IVar6 = local_1d0;
                local_1d0 = IVar7;
                (*(code *)PTR__objc_release_00124188)(IVar6);
              }
              else {
                IVar7 = NSString::stringWithFormat_
                                  ((ID)PTR__OBJC_CLASS___NSString_001416d0,&cf_________);
                IVar6 = local_1d0;
                local_1d0 = IVar7;
                (*(code *)PTR__objc_release_00124188)(IVar6);
              }
              IVar6 = objc_stub::length(local_190);
              if ((IVar6 == 0) ||
                 (IVar6 = objc_stub::containsObject_(_recordedCollectedBubbles,local_1d0),
                 (IVar6 & 1) == 0)) {
                IVar6 = objc_stub::length(local_190);
                if (IVar6 != 0) {
                  IVar6 = objc_stub::count(_recordedCollectedBubbles);
                  if (1000 < IVar6) {
                    objc_stub::removeAllObjects(_recordedCollectedBubbles);
                  }
                  objc_stub::addObject_(_recordedCollectedBubbles,local_1d0);
                }
                IVar6 = objc_stub::length(local_190);
                if (IVar6 != 0) {
                  uVar5 = (*(code *)PTR__objc_retain_00124190)(local_b0);
                  _objc_sync_enter();
                  IVar6 = _pendingCollectBubbles;
                  IVar7 = NSString::stringWithFormat_
                                    ((ID)PTR__OBJC_CLASS___NSString_001416d0,&cf______);
                  objc_stub::removeObject_(IVar6);
                  (*(code *)PTR__objc_release_00124188)(IVar7);
                  _objc_sync_exit(uVar5);
                  (*(code *)PTR__objc_release_00124188)(uVar5);
                }
                objc_stub::checkAndResetTodayEnergyIfNeeded(local_b0);
                local_1e8 = NSUserDefaults::standardUserDefaults
                                      ((ID)PTR__OBJC_CLASS___NSUserDefaults_001416c8);
                IVar6 = local_b0;
                IVar7 = objc_stub::integerValue(local_150);
                IVar9 = objc_stub::totalCollectedEnergy(IVar6);
                objc_stub::setTotalCollectedEnergy_(IVar6,IVar9 + IVar7);
                IVar6 = local_b0;
                IVar7 = objc_stub::integerValue(local_150);
                IVar9 = objc_stub::todayCollectedEnergy(IVar6);
                objc_stub::setTodayCollectedEnergy_(IVar6,IVar9 + IVar7);
                IVar6 = local_1e8;
                IVar7 = objc_stub::totalCollectedEnergy(local_b0);
                objc_stub::setInteger_forKey_(IVar6,IVar7,&cf_totalCollectedEnergy);
                IVar6 = local_1e8;
                IVar7 = objc_stub::todayCollectedEnergy(local_b0);
                objc_stub::setInteger_forKey_(IVar6,IVar7,&cf_todayCollectedEnergy);
                objc_stub::synchronize(local_1e8);
                IVar6 = local_178;
                IVar7 = objc_stub::myUserId(local_b0);
                IVar6 = objc_stub::isEqualToString_(IVar6);
                bVar2 = 1;
                if ((IVar6 & 1) == 0) {
                  bVar2 = local_151;
                }
                (*(code *)PTR__objc_release_00124188)(IVar7);
                local_1e9 = bVar2 & 1;
                local_1f8 = (cfstringStruct *)(*(code *)PTR__objc_retain_00124190)(&cf__);
                if ((local_151 & 1) == 0) {
                  if ((local_1e9 & 1) == 0) {
                    IVar6 = objc_stub::friendsName(local_b0);
                    IVar7 = objc_stub::objectForKeyedSubscript_(IVar6,local_178);
                    uVar5 = _objc_opt_class(PTR__OBJC_CLASS___NSDictionary_00141748);
                    uVar4 = _objc_opt_isKindOfClass(IVar7,uVar5);
                    local_209 = 0;
                    local_219 = false;
                    bVar1 = (uVar4 & 1) == 0;
                    if (bVar1) {
                      local_6e8 = 0;
                    }
                    else {
                      local_208 = objc_stub::friendsName(local_b0);
                      local_209 = 1;
                      local_6e8 = objc_stub::objectForKeyedSubscript_(local_208,local_178);
                      local_218 = local_6e8;
                    }
                    local_219 = !bVar1;
                    local_200 = (*(code *)PTR__objc_retain_00124190)(local_6e8);
                    if ((local_219 & 1U) != 0) {
                      (*(code *)PTR__objc_release_00124188)(local_218);
                    }
                    if ((local_209 & 1) != 0) {
                      (*(code *)PTR__objc_release_00124188)(local_208);
                    }
                    (*(code *)PTR__objc_release_00124188)(IVar7);
                    (*(code *)PTR__objc_release_00124188)(IVar6);
                    IVar6 = objc_stub::objectForKeyedSubscript_(local_200,&cf_displayName);
                    uVar5 = _objc_opt_class(PTR__OBJC_CLASS___NSString_001416d0);
                    uVar4 = _objc_opt_isKindOfClass(IVar6,uVar5);
                    local_231 = false;
                    bVar1 = (uVar4 & 1) == 0;
                    if (bVar1) {
                      local_718 = 0;
                    }
                    else {
                      local_718 = objc_stub::objectForKeyedSubscript_(local_200,&cf_displayName);
                      local_230 = local_718;
                    }
                    local_231 = !bVar1;
                    local_228 = (*(code *)PTR__objc_retain_00124190)(local_718);
                    if ((local_231 & 1U) != 0) {
                      (*(code *)PTR__objc_release_00124188)(local_230);
                    }
                    (*(code *)PTR__objc_release_00124188)(IVar6);
                    IVar6 = objc_stub::length(local_228);
                    if (IVar6 == 0) {
                      IVar6 = objc_stub::objectForKeyedSubscript_(local_200,&cf_name);
                      uVar5 = _objc_opt_class(PTR__OBJC_CLASS___NSString_001416d0);
                      uVar4 = _objc_opt_isKindOfClass(IVar6,uVar5);
                      local_241 = false;
                      bVar1 = (uVar4 & 1) == 0;
                      if (bVar1) {
                        local_750 = 0;
                      }
                      else {
                        local_750 = objc_stub::objectForKeyedSubscript_(local_200,&cf_name);
                        local_240 = local_750;
                      }
                      local_241 = !bVar1;
                      local_228 = local_750;
                      if (local_241) {
                        (*(code *)PTR__objc_release_00124188)(local_240);
                      }
                      (*(code *)PTR__objc_release_00124188)(IVar6);
                    }
                    IVar6 = objc_stub::length(local_228);
                    local_251 = false;
                    if (IVar6 == 0) {
                      local_768 = &cf__YS;
                    }
                    else {
                      local_768 = (cfstringStruct *)
                                  NSString::stringWithFormat_
                                            ((ID)PTR__OBJC_CLASS___NSString_001416d0,&cf__YS_);
                      local_250 = local_768;
                    }
                    local_251 = IVar6 != 0;
                    local_1f8 = local_768;
                    if (local_251) {
                      (*(code *)PTR__objc_release_00124188)(local_250);
                    }
                    local_228 = 0;
                    local_200 = 0;
                  }
                }
                else {
                  local_1f8 = &cf_Ob0W_bRir_;
                }
                puVar3 = PTR__OBJC_CLASS___NSString_001416d0;
                local_269 = 0;
                local_279 = 0;
                local_289 = 0;
                if ((local_151 & 1) == 0) {
                  if ((local_1e9 & 1) == 0) {
                    objc_stub::integerValue(local_150);
                    objc_stub::todayCollectedEnergy(local_b0);
                    local_7b8 = NSString::stringWithFormat_((ID)puVar3,&cf_bR6eS_);
                    local_289 = 1;
                    local_288 = local_7b8;
                  }
                  else {
                    objc_stub::integerValue(local_150);
                    objc_stub::todayCollectedEnergy(local_b0);
                    local_7b8 = NSString::stringWithFormat_((ID)puVar3,&cf_bR6eS__);
                    local_279 = 1;
                    local_278 = local_7b8;
                  }
                  local_790 = local_7b8;
                }
                else {
                  objc_stub::integerValue(local_150);
                  objc_stub::todayCollectedEnergy(local_b0);
                  local_790 = NSString::stringWithFormat_((ID)puVar3,&cf_bR6eSOb0W_);
                  local_269 = 1;
                  local_268 = local_790;
                }
                local_260 = (*(code *)PTR__objc_retain_00124190)(local_790);
                if ((local_289 & 1) != 0) {
                  (*(code *)PTR__objc_release_00124188)(local_288);
                }
                if ((local_279 & 1) != 0) {
                  (*(code *)PTR__objc_release_00124188)(local_278);
                }
                if ((local_269 & 1) != 0) {
                  (*(code *)PTR__objc_release_00124188)(local_268);
                }
                objc_stub::recordStage_(local_b0,local_260);
                if (((((local_1e9 & 1) == 0) && (IVar6 = objc_stub::length(local_178), IVar6 != 0))
                    && ((local_151 & 1) == 0)) &&
                   ((IVar6 = objc_stub::isScanRunning(local_b0), (IVar6 & 1) != 0 &&
                    (IVar6 = objc_stub::enableAutoCollect(local_b0), (IVar6 & 1) != 0)))) {
                  local_28a = 0;
                  uVar5 = (*(code *)PTR__objc_retain_00124190)(local_b0);
                  _objc_sync_enter();
                  if (_sDoubleCollectCheckedUsers == 0) {
                    IVar7 = NSMutableSet::set((ID)PTR__OBJC_CLASS___NSMutableSet_001418d8);
                    IVar6 = _sDoubleCollectCheckedUsers;
                    _sDoubleCollectCheckedUsers = IVar7;
                    (*(code *)PTR__objc_release_00124188)(IVar6);
                  }
                  IVar6 = objc_stub::containsObject_(_sDoubleCollectCheckedUsers,local_178);
                  if ((IVar6 & 1) == 0) {
                    objc_stub::addObject_(_sDoubleCollectCheckedUsers,local_178);
                    local_28a = 1;
                  }
                  _objc_sync_exit(uVar5);
                  (*(code *)PTR__objc_release_00124188)(uVar5);
                  IVar6 = local_b0;
                  if ((local_28a & 1) != 0) {
                    IVar7 = NSString::stringWithFormat_
                                      ((ID)PTR__OBJC_CLASS___NSString_001416d0,&::cf_e);
                    objc_stub::recordStage_(IVar6);
                    (*(code *)PTR__objc_release_00124188)(IVar7);
                    dVar10 = _dispatch_time(0,350000000);
                    uVar5 = _globalSerialQueueQuery;
                    local_2c0 = PTR___NSConcreteStackBlock_00124210;
                    local_2b8 = 0xc2000000;
                    local_2b4 = 0;
                    local_2b0 = 
                    ___54__AntForestManager_recordCollectedEnergyFromResponse___block_invoke;
                    local_2a8 = &___block_descriptor_48_e8_32s40s_e5_v8__0l;
                    local_2a0 = (*(code *)PTR__objc_retain_00124190)(local_b0);
                    local_298 = (*(code *)PTR__objc_retain_00124190)(local_178);
                    _dispatch_after(dVar10,uVar5,&local_2c0);
                    local_298 = 0;
                    local_2a0 = 0;
                  }
                }
                local_260 = 0;
                local_1f8 = (cfstringStruct *)0x0;
                local_1e8 = 0;
                local_c4 = 0;
              }
              else {
                local_c4 = 2;
              }
              local_1d0 = 0;
              local_1b8 = 0;
              local_190 = 0;
              local_178 = 0;
            }
            else {
              local_c4 = 2;
            }
          }
          local_150 = 0;
          local_100 = 0;
        }
      }
      else {
        objc_stub::addObjectsFromArray_(local_f0,local_f8);
        local_c4 = 2;
      }
      local_f8 = 0;
    }
    local_f0 = 0;
    local_c4 = 0;
  }
  else {
    local_c4 = 1;
  }
  local_e0 = 0;
  local_d8 = 0;
  local_d0 = 0;
LAB_000b291c:
  local_c0 = 0;
  if (*(long *)PTR____stack_chk_guard_00124230 - local_28 != 0) {
                    /* WARNING: Subroutine does not return */
    ___stack_chk_fail(*(long *)PTR____stack_chk_guard_00124230 - local_28);
  }
  return;
}

