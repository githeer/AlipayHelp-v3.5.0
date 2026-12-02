
/* WARNING: Function: _objc_storeStrong replaced with injection: _objc_store_fixup */
/* WARNING: Function: _objc_retainAutoreleasedReturnValue replaced with injection:
   _objc_retain_fixup */
/* Function Stack Size: 0x20 bytes */

void AntForestManager::learnSceneCodesFromResponse_fallback_
               (ID param_1,SEL param_2,ID param_3,ID param_4)

{
  undefined *puVar1;
  uint uVar2;
  undefined8 uVar3;
  ID IVar4;
  ID IVar5;
  undefined *puVar6;
  ID IVar7;
  ID IVar8;
  long lVar9;
  undefined8 uVar10;
  long lVar11;
  undefined *local_450;
  ulong local_3c8;
  ulong local_3c0;
  ulong local_370;
  ulong local_368;
  ID local_320;
  ID local_308;
  undefined1 auStack_240 [8];
  long local_238;
  long *local_230;
  undefined8 local_200;
  undefined1 auStack_1f8 [8];
  long local_1f0;
  long *local_1e8;
  undefined8 local_1b8;
  byte local_1a9;
  ID local_1a8;
  byte local_199;
  ID local_198;
  ID local_190;
  ID local_188;
  int local_17c;
  ID local_178;
  long local_170;
  ID local_168;
  ID local_150;
  ID local_148;
  ID local_140;
  SEL local_138;
  ID local_130;
  undefined1 auStack_128 [128];
  undefined1 auStack_a8 [128];
  long local_28;
  
  local_28 = *(long *)PTR____stack_chk_guard_00124230;
  local_148 = param_4;
  local_140 = param_3;
  local_138 = param_2;
  local_130 = param_1;
  local_150 = NSMutableSet::set((ID)PTR__OBJC_CLASS___NSMutableSet_001418d8);
  local_168 = NSMutableArray::array((ID)PTR__OBJC_CLASS___NSMutableArray_00141730);
  IVar4 = local_140;
  uVar3 = _objc_opt_class(PTR__OBJC_CLASS___NSDictionary_00141748);
  uVar2 = _objc_opt_isKindOfClass(IVar4,uVar3);
  if ((uVar2 & 1) != 0) {
    objc_stub::addObject_(local_168,local_140);
  }
  IVar4 = local_148;
  uVar3 = _objc_opt_class(PTR__OBJC_CLASS___NSDictionary_00141748);
  uVar2 = _objc_opt_isKindOfClass(IVar4,uVar3);
  if (((uVar2 & 1) != 0) && (local_148 - local_140 != 0)) {
    objc_stub::addObject_(local_168,local_148 - local_140,local_148);
  }
  local_170 = 0;
  while( true ) {
    IVar4 = objc_stub::count(local_168);
    lVar9 = local_170;
    if (IVar4 != 0) {
      local_170 = local_170 + 1;
    }
    if (IVar4 == 0 || 599 < lVar9) break;
    local_178 = objc_stub::lastObject(local_168);
    objc_stub::removeLastObject(local_168);
    IVar4 = local_178;
    uVar3 = _objc_opt_class(PTR__OBJC_CLASS___NSDictionary_00141748);
    uVar2 = _objc_opt_isKindOfClass(IVar4,uVar3);
    if ((uVar2 & 1) == 0) {
      local_17c = 3;
    }
    else {
      local_188 = (*(code *)PTR__objc_retain_00124190)(local_178);
      IVar4 = objc_stub::objectForKeyedSubscript_(local_188,&cf_sceneCode);
      local_199 = 0;
      local_1a9 = 0;
      if (IVar4 == 0) {
        local_320 = objc_stub::objectForKeyedSubscript_(local_188,&cf_iepSceneCode);
        local_199 = 1;
        local_198 = local_320;
        if (local_320 == 0) {
          local_320 = objc_stub::objectForKeyedSubscript_(local_188,&cf_taskSceneCode);
          local_1a9 = 1;
          local_1a8 = local_320;
        }
        local_308 = local_320;
      }
      else {
        local_308 = IVar4;
      }
      local_190 = (*(code *)PTR__objc_retain_00124190)(local_308);
      if ((local_1a9 & 1) != 0) {
        (*(code *)PTR__objc_release_00124188)(local_1a8);
      }
      if ((local_199 & 1) != 0) {
        (*(code *)PTR__objc_release_00124188)(local_198);
      }
      (*(code *)PTR__objc_release_00124188)(IVar4);
      IVar4 = local_190;
      uVar3 = _objc_opt_class(PTR__OBJC_CLASS___NSString_001416d0);
      uVar2 = _objc_opt_isKindOfClass(IVar4,uVar3);
      if ((uVar2 & 1) != 0) {
        IVar4 = objc_stub::length(local_190);
        if (2 < IVar4 && IVar4 - 3 != 0) {
          objc_stub::addObject_(local_150,IVar4 - 3,local_190);
        }
      }
      _memset(auStack_1f8,0,0x40);
      IVar4 = objc_stub::allValues(local_188);
      local_368 = objc_stub::countByEnumeratingWithState_objects_count_
                            (IVar4,auStack_1f8,auStack_a8,0x10);
      if (local_368 != 0) {
        lVar9 = *local_1e8;
        local_370 = 0;
        do {
          do {
            if (*local_1e8 - lVar9 != 0) {
              _objc_enumerationMutation(*local_1e8 - lVar9,IVar4);
            }
            uVar10 = *(undefined8 *)(local_1f0 + local_370 * 8);
            local_1b8 = uVar10;
            uVar3 = _objc_opt_class(PTR__OBJC_CLASS___NSArray_001416f8);
            uVar2 = _objc_opt_isKindOfClass(uVar10,uVar3);
            uVar3 = local_1b8;
            if ((uVar2 & 1) == 0) {
              uVar10 = _objc_opt_class(PTR__OBJC_CLASS___NSDictionary_00141748);
              uVar2 = _objc_opt_isKindOfClass(uVar3,uVar10);
              if ((uVar2 & 1) != 0) {
                objc_stub::addObject_(local_168,local_1b8);
              }
            }
            else {
              _memset(auStack_240,0,0x40);
              IVar5 = (*(code *)PTR__objc_retain_00124190)(local_1b8);
              local_3c0 = objc_stub::countByEnumeratingWithState_objects_count_
                                    (IVar5,auStack_240,auStack_128,0x10);
              if (local_3c0 != 0) {
                lVar11 = *local_230;
                local_3c8 = 0;
                do {
                  do {
                    if (*local_230 - lVar11 != 0) {
                      _objc_enumerationMutation(*local_230 - lVar11,IVar5);
                    }
                    uVar10 = *(undefined8 *)(local_238 + local_3c8 * 8);
                    local_200 = uVar10;
                    uVar3 = _objc_opt_class(PTR__OBJC_CLASS___NSDictionary_00141748);
                    uVar2 = _objc_opt_isKindOfClass(uVar10,uVar3);
                    if ((uVar2 & 1) != 0) {
                      objc_stub::addObject_(local_168,local_200);
                    }
                    local_3c8 = local_3c8 + 1;
                  } while (local_3c8 < local_3c0);
                  local_3c0 = objc_stub::countByEnumeratingWithState_objects_count_
                                        (IVar5,auStack_240,auStack_128,0x10);
                  local_3c8 = 0;
                } while (local_3c0 != 0);
              }
              (*(code *)PTR__objc_release_00124188)(IVar5);
            }
            local_370 = local_370 + 1;
          } while (local_370 < local_368);
          local_368 = objc_stub::countByEnumeratingWithState_objects_count_
                                (IVar4,auStack_1f8,auStack_a8,0x10);
          local_370 = 0;
        } while (local_368 != 0);
      }
      (*(code *)PTR__objc_release_00124188)(IVar4);
      local_190 = 0;
      local_188 = 0;
      local_17c = 0;
    }
    local_178 = 0;
  }
  IVar4 = objc_stub::count(local_150);
  if (IVar4 == 0) {
    local_17c = 1;
  }
  else {
    IVar4 = NSUserDefaults::standardUserDefaults((ID)PTR__OBJC_CLASS___NSUserDefaults_001416c8);
    puVar1 = PTR__OBJC_CLASS___NSMutableSet_001418d8;
    puVar6 = (undefined *)NSUserDefaults::arrayForKey_(IVar4,&cf_afpLearnedSceneCodes);
    if (puVar6 == (undefined *)0x0) {
      local_450 = PTR____NSArray0__struct_00124328;
    }
    else {
      local_450 = puVar6;
    }
    IVar5 = NSMutableSet::setWithArray_((ID)puVar1,local_450);
    (*(code *)PTR__objc_release_00124188)(puVar6);
    IVar7 = NSMutableSet::count(IVar5);
    NSMutableSet::unionSet_(IVar5,local_150);
    IVar8 = NSMutableSet::count(IVar5);
    if (IVar7 < IVar8) {
      IVar7 = NSMutableSet::allObjects(IVar5);
      NSUserDefaults::setObject_forKey_(IVar4,IVar7,&cf_afpLearnedSceneCodes);
      (*(code *)PTR__objc_release_00124188)(IVar7);
      IVar4 = local_130;
      puVar1 = PTR__OBJC_CLASS___NSString_001416d0;
      NSMutableSet::count(IVar5);
      NSMutableSet::count(IVar5);
      IVar5 = NSString::stringWithFormat_((ID)puVar1,&cf_NR);
      objc_stub::recordStage_(IVar4);
      (*(code *)PTR__objc_release_00124188)(IVar5);
    }
    local_17c = 0;
  }
  local_168 = 0;
  local_150 = 0;
  if (local_17c == 0) {
    local_17c = 0;
  }
  local_148 = 0;
  local_140 = 0;
  if (*(long *)PTR____stack_chk_guard_00124230 - local_28 != 0) {
                    /* WARNING: Subroutine does not return */
    ___stack_chk_fail(*(long *)PTR____stack_chk_guard_00124230 - local_28);
  }
  return;
}

