void AntForestManager::learnSceneCodesFromResponse_fallback_
               (ID param_1,SEL param_2,ID param_3,ID param_4)
{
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
      IVar4 = objc_stub::objectForKeyedSubscript_(local_188,&cf_sceneCode);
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
      if ((local_1a9 & 1) != 0) {
      }
      if ((local_199 & 1) != 0) {
      }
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
              local_3c0 = objc_stub::countByEnumeratingWithState_objects_count_
                                    (IVar5,auStack_240,auStack_128,0x10);
              if (local_3c0 != 0) {
                lVar11 = *local_230;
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
                } while (local_3c0 != 0);
              }
            }
            local_370 = local_370 + 1;
          } while (local_370 < local_368);
          local_368 = objc_stub::countByEnumeratingWithState_objects_count_
                                (IVar4,auStack_1f8,auStack_a8,0x10);
        } while (local_368 != 0);
      }
    }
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
    IVar7 = NSMutableSet::count(IVar5);
    NSMutableSet::unionSet_(IVar5,local_150);
    IVar8 = NSMutableSet::count(IVar5);
    if (IVar7 < IVar8) {
      IVar7 = NSMutableSet::allObjects(IVar5);
      NSUserDefaults::setObject_forKey_(IVar4,IVar7,&cf_afpLearnedSceneCodes);
      IVar4 = local_130;
      puVar1 = PTR__OBJC_CLASS___NSString_001416d0;
      NSMutableSet::count(IVar5);
      NSMutableSet::count(IVar5);
      IVar5 = NSString::stringWithFormat_((ID)puVar1,&cf_NR);
      objc_stub::recordStage_(IVar4);
    }
  }
  if (local_17c == 0) {
  }
  }
  return;
}