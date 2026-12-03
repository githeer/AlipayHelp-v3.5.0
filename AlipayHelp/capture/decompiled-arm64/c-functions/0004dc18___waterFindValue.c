
/* WARNING: Function: _objc_storeStrong replaced with injection: _objc_store_fixup */
/* WARNING: Function: _objc_autoreleaseReturnValue replaced with injection: _objc_retain_fixup */
/* WARNING: Function: _objc_retainAutoreleasedReturnValue replaced with injection:
   _objc_retain_fixup */

undefined8 _waterFindValue(ID param_1,undefined8 param_2,ulong param_3)

{
  bool bVar1;
  undefined8 uVar2;
  ulong uVar3;
  ID IVar4;
  long lVar5;
  long lVar6;
  ulong local_290;
  ulong local_288;
  ulong local_248;
  ulong local_240;
  undefined1 auStack_1f0 [8];
  long local_1e8;
  long *local_1e0;
  undefined8 local_1b0;
  long local_1a8;
  undefined1 auStack_1a0 [8];
  long local_198;
  long *local_190;
  undefined8 local_160;
  ID local_158;
  uint local_14c;
  ulong local_148;
  undefined8 local_140;
  ID local_138;
  undefined8 local_130;
  undefined1 auStack_128 [128];
  undefined1 auStack_a8 [128];
  long local_28;
  
  local_28 = *(long *)PTR____stack_chk_guard_00124230;
  local_148 = param_3;
  if (8 < param_3) {
    local_130 = 0;
    local_14c = 1;
    goto LAB_0004e090;
  }
  local_140 = param_2;
  local_138 = param_1;
  uVar2 = _objc_opt_class(PTR__OBJC_CLASS___NSDictionary_00141748);
  uVar3 = _objc_opt_isKindOfClass(param_1,uVar2);
  IVar4 = local_138;
  if ((uVar3 & 1) == 0) {
    uVar2 = _objc_opt_class(PTR__OBJC_CLASS___NSArray_001416f8);
    uVar3 = _objc_opt_isKindOfClass(IVar4,uVar2);
    if ((uVar3 & 1) != 0) {
      _memset(auStack_1f0,0,0x40);
      IVar4 = (*(code *)PTR__objc_retain_00124190)(local_138);
      local_288 = objc_stub::countByEnumeratingWithState_objects_count_
                            (IVar4,auStack_1f0,auStack_128,0x10);
      if (local_288 != 0) {
        lVar6 = *local_1e0;
        local_290 = 0;
        do {
          do {
            if (*local_1e0 - lVar6 != 0) {
              _objc_enumerationMutation(*local_1e0 - lVar6,IVar4);
            }
            local_1b0 = *(undefined8 *)(local_1e8 + local_290 * 8);
            lVar5 = _waterFindValue(local_1b0,local_140,local_148 + 1);
            if (lVar5 != 0) {
              local_130 = (*(code *)PTR__objc_retain_00124190)(lVar5);
            }
            local_14c = (uint)(lVar5 != 0);
            if (local_14c != 0) goto LAB_0004e058;
            local_290 = local_290 + 1;
          } while (local_290 < local_288);
          local_288 = objc_stub::countByEnumeratingWithState_objects_count_
                                (IVar4,auStack_1f0,auStack_128,0x10);
          local_290 = 0;
        } while (local_288 != 0);
      }
      local_14c = 0;
LAB_0004e058:
      (*(code *)PTR__objc_release_00124188)(IVar4);
      goto joined_r0x0004e06c;
    }
  }
  else {
    local_158 = objc_stub::objectForKeyedSubscript_(local_138,local_140);
    if (local_158 == 0) {
      _memset(auStack_1a0,0,0x40);
      IVar4 = objc_stub::allValues(local_138);
      local_240 = objc_stub::countByEnumeratingWithState_objects_count_
                            (IVar4,auStack_1a0,auStack_a8,0x10);
      if (local_240 != 0) {
        lVar6 = *local_190;
        local_248 = 0;
        do {
          do {
            if (*local_190 - lVar6 != 0) {
              _objc_enumerationMutation(*local_190 - lVar6,IVar4);
            }
            local_160 = *(undefined8 *)(local_198 + local_248 * 8);
            local_1a8 = _waterFindValue(local_160,local_140,local_148 + 1);
            bVar1 = local_1a8 != 0;
            if (bVar1) {
              local_130 = (*(code *)PTR__objc_retain_00124190)(local_1a8);
            }
            local_14c = (uint)bVar1;
            local_1a8 = 0;
            if (local_14c != 0) goto LAB_0004de78;
            local_248 = local_248 + 1;
          } while (local_248 < local_240);
          local_240 = objc_stub::countByEnumeratingWithState_objects_count_
                                (IVar4,auStack_1a0,auStack_a8,0x10);
          local_248 = 0;
        } while (local_240 != 0);
      }
      local_14c = 0;
LAB_0004de78:
      (*(code *)PTR__objc_release_00124188)(IVar4);
      if (local_14c == 0) {
        local_14c = 0;
      }
    }
    else {
      local_130 = (*(code *)PTR__objc_retain_00124190)(local_158);
      local_14c = 1;
    }
    local_158 = 0;
joined_r0x0004e06c:
    if (local_14c != 0) goto LAB_0004e090;
  }
  local_130 = 0;
  local_14c = 1;
LAB_0004e090:
  local_140 = 0;
  local_138 = 0;
  if (*(long *)PTR____stack_chk_guard_00124230 - local_28 != 0) {
                    /* WARNING: Subroutine does not return */
    ___stack_chk_fail(*(long *)PTR____stack_chk_guard_00124230 - local_28);
  }
  return local_130;
}

