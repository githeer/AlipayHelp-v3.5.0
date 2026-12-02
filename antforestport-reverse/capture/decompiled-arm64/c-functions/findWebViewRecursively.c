
/* WARNING: Function: _objc_storeStrong replaced with injection: _objc_store_fixup */
/* WARNING: Function: _objc_autoreleaseReturnValue replaced with injection: _objc_retain_fixup */
/* WARNING: Function: _objc_retainAutoreleasedReturnValue replaced with injection:
   _objc_retain_fixup */

undefined8 _findWebViewRecursively(ID param_1,undefined8 param_2)

{
  ulong uVar1;
  ID self;
  long lVar2;
  long lVar3;
  ulong local_158;
  ulong local_150;
  undefined1 auStack_110 [8];
  long local_108;
  long *local_100;
  undefined8 local_d0;
  uint local_c4;
  undefined8 local_c0;
  ID local_b8;
  undefined8 local_b0;
  undefined1 auStack_a8 [128];
  long local_28;
  
  local_28 = *(long *)PTR____stack_chk_guard_00124230;
  local_c0 = param_2;
  if (param_1 == 0) {
    local_b0 = 0;
    local_c4 = 1;
  }
  else {
    local_b8 = param_1;
    uVar1 = _objc_opt_respondsToSelector(param_1,param_2);
    if ((uVar1 & 1) == 0) {
      _memset(auStack_110,0,0x40);
      self = objc_stub::subviews(local_b8);
      local_150 = objc_stub::countByEnumeratingWithState_objects_count_
                            (self,auStack_110,auStack_a8,0x10);
      if (local_150 != 0) {
        lVar3 = *local_100;
        local_158 = 0;
        do {
          do {
            if (*local_100 - lVar3 != 0) {
              _objc_enumerationMutation(*local_100 - lVar3,self);
            }
            local_d0 = *(undefined8 *)(local_108 + local_158 * 8);
            lVar2 = _findWebViewRecursively(local_d0,local_c0);
            if (lVar2 != 0) {
              local_b0 = (*(code *)PTR__objc_retain_00124190)(lVar2);
            }
            local_c4 = (uint)(lVar2 != 0);
            if (local_c4 != 0) goto LAB_0003e6b8;
            local_158 = local_158 + 1;
          } while (local_158 < local_150);
          local_150 = objc_stub::countByEnumeratingWithState_objects_count_
                                (self,auStack_110,auStack_a8,0x10);
          local_158 = 0;
        } while (local_150 != 0);
      }
      local_c4 = 0;
LAB_0003e6b8:
      (*(code *)PTR__objc_release_00124188)(self);
      if (local_c4 == 0) {
        local_b0 = 0;
        local_c4 = 1;
      }
    }
    else {
      local_b0 = (*(code *)PTR__objc_retain_00124190)(local_b8);
      local_c4 = 1;
    }
  }
  local_b8 = 0;
  if (*(long *)PTR____stack_chk_guard_00124230 - local_28 != 0) {
                    /* WARNING: Subroutine does not return */
    ___stack_chk_fail(*(long *)PTR____stack_chk_guard_00124230 - local_28);
  }
  return local_b0;
}

