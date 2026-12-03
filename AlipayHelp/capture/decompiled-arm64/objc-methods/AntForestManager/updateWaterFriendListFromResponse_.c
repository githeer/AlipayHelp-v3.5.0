
/* WARNING: Function: _objc_storeStrong replaced with injection: _objc_store_fixup */
/* WARNING: Function: _objc_retainAutoreleasedReturnValue replaced with injection:
   _objc_retain_fixup */
/* WARNING: Restarted to delay deadcode elimination for space: ram */
/* Function Stack Size: 0x18 bytes */

void AntForestManager::updateWaterFriendListFromResponse_(ID param_1,SEL param_2,ID param_3)

{
  bool bVar1;
  undefined *puVar2;
  ID IVar3;
  undefined8 uVar4;
  ulong uVar5;
  ID IVar6;
  ID IVar7;
  undefined **ppuVar8;
  ID IVar9;
  ID self;
  ID IVar10;
  ID self_00;
  long lVar11;
  ID local_388;
  undefined **local_358;
  ulong local_330;
  ulong local_328;
  ID local_300;
  ID local_2f0;
  ID local_2e0;
  ulong local_2a8;
  ulong local_2a0;
  ID local_280;
  ID local_258;
  undefined1 auStack_238 [8];
  long local_230;
  long *local_228;
  ID local_1f8;
  bool local_1e9;
  ID local_1e8;
  bool local_1d9;
  ID local_1d8;
  ID local_1d0;
  bool local_1c1;
  ID local_1c0;
  ID local_1b8;
  ID local_1b0;
  undefined1 auStack_1a8 [8];
  long local_1a0;
  long *local_198;
  ID local_168;
  bool local_159;
  ID local_158;
  ID local_150;
  undefined4 local_144;
  ID local_140;
  SEL local_138;
  ID local_130;
  undefined1 auStack_128 [128];
  undefined1 auStack_a8 [128];
  long local_28;
  
  local_28 = *(long *)PTR____stack_chk_guard_00124230;
  local_138 = param_2;
  local_130 = param_1;
  if ((_waterFriendRefreshPending & 1) == 0) {
    local_144 = 1;
  }
  else {
    local_140 = param_3;
    IVar3 = objc_stub::objectForKeyedSubscript_(param_3,&cf_contactsDicArray);
    uVar4 = _objc_opt_class(PTR__OBJC_CLASS___NSArray_001416f8);
    uVar5 = _objc_opt_isKindOfClass(IVar3,uVar4);
    local_159 = false;
    bVar1 = (uVar5 & 1) == 0;
    if (bVar1) {
      local_280 = 0;
    }
    else {
      local_280 = objc_stub::objectForKeyedSubscript_(local_140,&cf_contactsDicArray);
      local_158 = local_280;
    }
    local_159 = !bVar1;
    local_150 = (*(code *)PTR__objc_retain_00124190)(local_280);
    if ((local_159 & 1U) != 0) {
      (*(code *)PTR__objc_release_00124188)(local_158);
    }
    (*(code *)PTR__objc_release_00124188)(IVar3);
    IVar3 = objc_stub::count(local_150);
    if (IVar3 != 0) {
      _memset(auStack_1a8,0,0x40);
      IVar3 = (*(code *)PTR__objc_retain_00124190)(local_150);
      local_2a0 = objc_stub::countByEnumeratingWithState_objects_count_
                            (IVar3,auStack_1a8,auStack_a8,0x10);
      if (local_2a0 != 0) {
        lVar11 = *local_198;
        local_2a8 = 0;
        do {
          do {
            if (*local_198 - lVar11 != 0) {
              _objc_enumerationMutation(*local_198 - lVar11,IVar3);
            }
            local_168 = *(ID *)(local_1a0 + local_2a8 * 8);
            local_1b0 = extractUserIdFromDictionary_((ID)PTR_AntForestManager_001416e8,local_168);
            IVar6 = objc_stub::length(local_1b0);
            IVar7 = local_168;
            if (IVar6 != 0) {
              IVar6 = objc_stub::friendsName(local_130);
              objc_stub::setObject_forKeyedSubscript_(IVar6,IVar7,local_1b0);
              (*(code *)PTR__objc_release_00124188)(IVar6);
            }
            local_1b0 = 0;
            local_2a8 = local_2a8 + 1;
          } while (local_2a8 < local_2a0);
          local_2a0 = objc_stub::countByEnumeratingWithState_objects_count_
                                (IVar3,auStack_1a8,auStack_a8,0x10);
          local_2a8 = 0;
        } while (local_2a0 != 0);
      }
      (*(code *)PTR__objc_release_00124188)(IVar3);
    }
    IVar3 = objc_stub::objectForKeyedSubscript_(local_140,&cf_resData);
    uVar4 = _objc_opt_class(PTR__OBJC_CLASS___NSDictionary_00141748);
    uVar5 = _objc_opt_isKindOfClass(IVar3,uVar4);
    local_1c1 = false;
    bVar1 = (uVar5 & 1) == 0;
    if (bVar1) {
      local_2e0 = 0;
    }
    else {
      local_2e0 = objc_stub::objectForKeyedSubscript_(local_140,&cf_resData);
      local_1c0 = local_2e0;
    }
    local_1c1 = !bVar1;
    local_1b8 = (*(code *)PTR__objc_retain_00124190)(local_2e0);
    if ((local_1c1 & 1U) != 0) {
      (*(code *)PTR__objc_release_00124188)(local_1c0);
    }
    (*(code *)PTR__objc_release_00124188)(IVar3);
    IVar3 = objc_stub::objectForKeyedSubscript_(local_1b8,&cf_totalDatas);
    uVar4 = _objc_opt_class(PTR__OBJC_CLASS___NSArray_001416f8);
    uVar5 = _objc_opt_isKindOfClass(IVar3,uVar4);
    local_1d9 = false;
    bVar1 = (uVar5 & 1) == 0;
    if (bVar1) {
      local_2f0 = 0;
    }
    else {
      local_2f0 = objc_stub::objectForKeyedSubscript_(local_1b8,&cf_totalDatas);
      local_1d8 = local_2f0;
    }
    local_1d9 = !bVar1;
    local_1d0 = (*(code *)PTR__objc_retain_00124190)(local_2f0);
    if ((local_1d9 & 1U) != 0) {
      (*(code *)PTR__objc_release_00124188)(local_1d8);
    }
    (*(code *)PTR__objc_release_00124188)(IVar3);
    IVar3 = objc_stub::count(local_1d0);
    if (IVar3 == 0) {
      IVar3 = objc_stub::objectForKeyedSubscript_(local_1b8,&cf_friendRanking);
      uVar4 = _objc_opt_class(PTR__OBJC_CLASS___NSArray_001416f8);
      uVar5 = _objc_opt_isKindOfClass(IVar3,uVar4);
      local_1e9 = false;
      bVar1 = (uVar5 & 1) == 0;
      if (bVar1) {
        local_300 = 0;
      }
      else {
        local_300 = objc_stub::objectForKeyedSubscript_(local_1b8,&cf_friendRanking);
        local_1e8 = local_300;
      }
      local_1e9 = !bVar1;
      local_1d0 = local_300;
      if (local_1e9) {
        (*(code *)PTR__objc_release_00124188)(local_1e8);
      }
      (*(code *)PTR__objc_release_00124188)(IVar3);
    }
    IVar3 = objc_stub::count(local_1d0);
    if (IVar3 == 0) {
      local_144 = 1;
    }
    else {
      IVar3 = objc_stub::friendsRank(local_130);
      objc_stub::removeAllObjects(IVar3);
      (*(code *)PTR__objc_release_00124188)(IVar3);
      _memset(auStack_238,0,0x40);
      IVar3 = (*(code *)PTR__objc_retain_00124190)(local_1d0);
      local_328 = objc_stub::countByEnumeratingWithState_objects_count_
                            (IVar3,auStack_238,auStack_128,0x10);
      if (local_328 != 0) {
        lVar11 = *local_228;
        local_330 = 0;
        do {
          do {
            if (*local_228 - lVar11 != 0) {
              _objc_enumerationMutation(*local_228 - lVar11,IVar3);
            }
            local_1f8 = *(ID *)(local_230 + local_330 * 8);
            IVar7 = extractUserIdFromDictionary_((ID)PTR_AntForestManager_001416e8,local_1f8);
            IVar6 = objc_stub::length(IVar7);
            if (IVar6 != 0) {
              ppuVar8 = (undefined **)objc_stub::objectForKeyedSubscript_(local_1f8,&cf_rank);
              if (ppuVar8 == (undefined **)0x0) {
                local_358 = &PTR__OBJC_CLASS___NSConstantIntegerNumber_00139a78;
              }
              else {
                local_358 = ppuVar8;
              }
              IVar6 = objc_stub::friendsRank(local_130);
              objc_stub::setObject_forKeyedSubscript_(IVar6,local_358,IVar7);
              (*(code *)PTR__objc_release_00124188)(IVar6);
              (*(code *)PTR__objc_release_00124188)(ppuVar8);
              IVar6 = extractNameFromDictionary_((ID)PTR_AntForestManager_001416e8,local_1f8);
              IVar9 = objc_stub::length(IVar6);
              if (IVar9 != 0) {
                IVar9 = objc_stub::friendsName(local_130);
                self = objc_stub::objectForKeyedSubscript_(IVar9,IVar7);
                IVar10 = objc_stub::mutableCopy(self);
                if (IVar10 == 0) {
                  local_388 = NSMutableDictionary::dictionary
                                        ((ID)PTR__OBJC_CLASS___NSMutableDictionary_00141868);
                  local_258 = local_388;
                }
                else {
                  local_388 = IVar10;
                }
                self_00 = (*(code *)PTR__objc_retain_00124190)(local_388);
                if (IVar10 == 0) {
                  (*(code *)PTR__objc_release_00124188)(local_258);
                }
                (*(code *)PTR__objc_release_00124188)(IVar10);
                (*(code *)PTR__objc_release_00124188)(self);
                (*(code *)PTR__objc_release_00124188)(IVar9);
                NSMutableDictionary::setObject_forKeyedSubscript_(self_00,IVar6,&cf_displayName);
                IVar6 = objc_stub::friendsName(local_130);
                objc_stub::setObject_forKeyedSubscript_(IVar6,self_00,IVar7);
                (*(code *)PTR__objc_release_00124188)(IVar6);
              }
            }
            local_330 = local_330 + 1;
          } while (local_330 < local_328);
          local_328 = objc_stub::countByEnumeratingWithState_objects_count_
                                (IVar3,auStack_238,auStack_128,0x10);
          local_330 = 0;
        } while (local_328 != 0);
      }
      (*(code *)PTR__objc_release_00124188)(IVar3);
      puVar2 = PTR__OBJC_CLASS___NSKeyedArchiver_001418f0;
      IVar3 = objc_stub::friendsName(local_130);
      IVar7 = NSKeyedArchiver::archivedDataWithRootObject_requiringSecureCoding_error_
                        ((ID)puVar2,IVar3,0,0);
      (*(code *)PTR__objc_release_00124188)(IVar3);
      if (IVar7 != 0) {
        IVar3 = NSUserDefaults::standardUserDefaults((ID)PTR__OBJC_CLASS___NSUserDefaults_001416c8);
        NSUserDefaults::setObject_forKey_(IVar3,IVar7,&cf_friendsName);
        (*(code *)PTR__objc_release_00124188)(IVar3);
        IVar3 = NSUserDefaults::standardUserDefaults((ID)PTR__OBJC_CLASS___NSUserDefaults_001416c8);
        NSUserDefaults::synchronize(IVar3);
        (*(code *)PTR__objc_release_00124188)(IVar3);
      }
      IVar3 = local_130;
      puVar2 = PTR__OBJC_CLASS___NSString_001416d0;
      _waterFriendRefreshPending = 0;
      IVar7 = objc_stub::friendsRank(local_130);
      objc_stub::count(IVar7);
      IVar6 = NSString::stringWithFormat_((ID)puVar2,&cf_Gm4l);
      objc_stub::recordStage_(IVar3);
      (*(code *)PTR__objc_release_00124188)(IVar6);
      (*(code *)PTR__objc_release_00124188)(IVar7);
      IVar3 = NSNotificationCenter::defaultCenter
                        ((ID)PTR__OBJC_CLASS___NSNotificationCenter_001417a8);
      NSNotificationCenter::postNotificationName_object_(IVar3,&cf_WaterFriendListUpdated);
      (*(code *)PTR__objc_release_00124188)(IVar3);
      local_144 = 0;
    }
    local_1d0 = 0;
    local_1b8 = 0;
    local_150 = 0;
  }
  local_140 = 0;
  if (*(long *)PTR____stack_chk_guard_00124230 - local_28 != 0) {
                    /* WARNING: Subroutine does not return */
    ___stack_chk_fail(*(long *)PTR____stack_chk_guard_00124230 - local_28);
  }
  return;
}

