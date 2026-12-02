
/* WARNING: Function: _objc_storeStrong replaced with injection: _objc_store_fixup */
/* WARNING: Function: _objc_autoreleaseReturnValue replaced with injection: _objc_retain_fixup */
/* WARNING: Function: _objc_retainAutoreleasedReturnValue replaced with injection:
   _objc_retain_fixup */
/* Function Stack Size: 0x24 bytes */

ID AntForestManager::afpFindValueForKey_inObject_depth_
             (ID param_1,SEL param_2,ID param_3,ID param_4,int param_5)

{
  bool bVar1;
  ID self;
  undefined8 uVar2;
  ulong uVar3;
  ID IVar4;
  ID IVar5;
  ID IVar6;
  long lVar7;
  ulong local_2b8;
  ulong local_2b0;
  ulong local_250;
  ulong local_248;
  undefined1 auStack_200 [8];
  long local_1f8;
  long *local_1f0;
  undefined8 local_1c0;
  ID local_1b8;
  undefined1 auStack_1b0 [8];
  long local_1a8;
  long *local_1a0;
  undefined8 local_170;
  ID local_168;
  ID local_160;
  uint local_158;
  int local_154;
  ID local_150;
  ID local_148;
  SEL local_140;
  ID local_138;
  ID local_130;
  undefined1 auStack_128 [128];
  undefined1 auStack_a8 [128];
  long local_28;
  
  local_28 = *(long *)PTR____stack_chk_guard_00124230;
  local_154 = param_5;
  local_140 = param_2;
  local_138 = param_1;
  if ((3 < (int)param_5) || (param_4 == 0)) {
    local_130 = 0;
    local_158 = 1;
    goto LAB_000626a8;
  }
  local_150 = param_4;
  local_148 = param_3;
  uVar2 = _objc_opt_class(PTR__OBJC_CLASS___NSDictionary_00141748);
  uVar3 = _objc_opt_isKindOfClass(param_4,uVar2);
  IVar4 = local_150;
  if ((uVar3 & 1) == 0) {
    uVar2 = _objc_opt_class(PTR__OBJC_CLASS___NSArray_001416f8);
    uVar3 = _objc_opt_isKindOfClass(IVar4,uVar2);
    if ((uVar3 & 1) != 0) {
      _memset(auStack_200,0,0x40);
      IVar4 = (*(code *)PTR__objc_retain_00124190)(local_150);
      local_2b0 = objc_stub::countByEnumeratingWithState_objects_count_
                            (IVar4,auStack_200,auStack_128,0x10);
      if (local_2b0 != 0) {
        lVar7 = *local_1f0;
        local_2b8 = 0;
        do {
          do {
            if (*local_1f0 - lVar7 != 0) {
              _objc_enumerationMutation(*local_1f0 - lVar7,IVar4);
            }
            local_1c0 = *(undefined8 *)(local_1f8 + local_2b8 * 8);
            IVar6 = objc_stub::afpFindValueForKey_inObject_depth_
                              (local_138,local_148,local_1c0,(ulong)(local_154 + 1));
            if (IVar6 != 0) {
              local_130 = (*(code *)PTR__objc_retain_00124190)(IVar6);
            }
            local_158 = (uint)(IVar6 != 0);
            if (local_158 != 0) goto LAB_00062670;
            local_2b8 = local_2b8 + 1;
          } while (local_2b8 < local_2b0);
          local_2b0 = objc_stub::countByEnumeratingWithState_objects_count_
                                (IVar4,auStack_200,auStack_128,0x10);
          local_2b8 = 0;
        } while (local_2b0 != 0);
      }
      local_158 = 0;
LAB_00062670:
      (*(code *)PTR__objc_release_00124188)(IVar4);
      goto joined_r0x00062684;
    }
  }
  else {
    local_160 = (*(code *)PTR__objc_retain_00124190)(local_150);
    local_168 = objc_stub::objectForKeyedSubscript_(local_160,local_148);
    if (local_168 == 0) {
      _memset(auStack_1b0,0,0x40);
      IVar4 = objc_stub::allKeys(local_160);
      local_248 = objc_stub::countByEnumeratingWithState_objects_count_
                            (IVar4,auStack_1b0,auStack_a8,0x10);
      if (local_248 != 0) {
        lVar7 = *local_1a0;
        local_250 = 0;
        do {
          do {
            if (*local_1a0 - lVar7 != 0) {
              _objc_enumerationMutation(*local_1a0 - lVar7,IVar4);
            }
            self = local_138;
            IVar6 = local_148;
            local_170 = *(undefined8 *)(local_1a8 + local_250 * 8);
            IVar5 = objc_stub::objectForKeyedSubscript_(local_160,local_170);
            local_1b8 = objc_stub::afpFindValueForKey_inObject_depth_
                                  (self,IVar6,IVar5,(ulong)(local_154 + 1));
            (*(code *)PTR__objc_release_00124188)(IVar5);
            bVar1 = local_1b8 != 0;
            if (bVar1) {
              local_130 = (*(code *)PTR__objc_retain_00124190)(local_1b8);
            }
            local_158 = (uint)bVar1;
            local_1b8 = 0;
            if (local_158 != 0) goto LAB_00062478;
            local_250 = local_250 + 1;
          } while (local_250 < local_248);
          local_248 = objc_stub::countByEnumeratingWithState_objects_count_
                                (IVar4,auStack_1b0,auStack_a8,0x10);
          local_250 = 0;
        } while (local_248 != 0);
      }
      local_158 = 0;
LAB_00062478:
      (*(code *)PTR__objc_release_00124188)(IVar4);
      if (local_158 == 0) {
        local_158 = 0;
      }
    }
    else {
      local_130 = (*(code *)PTR__objc_retain_00124190)(local_168);
      local_158 = 1;
    }
    local_168 = 0;
    local_160 = 0;
joined_r0x00062684:
    if (local_158 != 0) goto LAB_000626a8;
  }
  local_130 = 0;
  local_158 = 1;
LAB_000626a8:
  local_150 = 0;
  local_148 = 0;
  if (*(long *)PTR____stack_chk_guard_00124230 - local_28 != 0) {
                    /* WARNING: Subroutine does not return */
    ___stack_chk_fail(*(long *)PTR____stack_chk_guard_00124230 - local_28);
  }
  return local_130;
}

