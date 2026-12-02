
/* WARNING: Function: _objc_retainAutoreleasedReturnValue replaced with injection:
   _objc_retain_fixup */

void __UIView_Toast__hideAllToasts_clearQueue__
               (ID param_1,undefined8 param_2,byte param_3,byte param_4)

{
  ID self;
  long lVar1;
  ulong local_138;
  ulong local_130;
  undefined1 auStack_108 [8];
  long local_100;
  long *local_f8;
  undefined8 local_c8;
  byte local_ba;
  byte local_b9;
  undefined8 local_b8;
  ID local_b0;
  undefined1 auStack_a8 [128];
  long local_28;
  
  local_28 = *(long *)PTR____stack_chk_guard_00124230;
  local_ba = param_4;
  local_b9 = param_3;
  local_b8 = param_2;
  local_b0 = param_1;
  if ((param_4 & 1) != 0) {
    objc_stub::clearToastQueue(param_1);
  }
  _memset(auStack_108,0,0x40);
  self = objc_stub::cs_activeToasts(local_b0);
  local_130 = objc_stub::countByEnumeratingWithState_objects_count_
                        (self,auStack_108,auStack_a8,0x10);
  if (local_130 != 0) {
    lVar1 = *local_f8;
    local_138 = 0;
    do {
      do {
        if (*local_f8 - lVar1 != 0) {
          _objc_enumerationMutation(*local_f8 - lVar1,self);
        }
        local_c8 = *(undefined8 *)(local_100 + local_138 * 8);
        objc_stub::hideToast_(local_b0,local_c8);
        local_138 = local_138 + 1;
      } while (local_138 < local_130);
      local_130 = objc_stub::countByEnumeratingWithState_objects_count_
                            (self,auStack_108,auStack_a8,0x10);
      local_138 = 0;
    } while (local_130 != 0);
  }
  (*(code *)PTR__objc_release_00124188)(self);
  if ((local_b9 & 1) != 0) {
    objc_stub::hideToastActivity(local_b0);
  }
  if (*(long *)PTR____stack_chk_guard_00124230 - local_28 != 0) {
                    /* WARNING: Subroutine does not return */
    ___stack_chk_fail(*(long *)PTR____stack_chk_guard_00124230 - local_28);
  }
  return;
}

