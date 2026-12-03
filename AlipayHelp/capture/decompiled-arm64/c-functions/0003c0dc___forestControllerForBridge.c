
/* WARNING: Function: _objc_storeStrong replaced with injection: _objc_store_fixup */
/* WARNING: Function: _objc_retainAutoreleasedReturnValue replaced with injection:
   _objc_retain_fixup */
/* WARNING: Function: _objc_autoreleaseReturnValue replaced with injection: _objc_retain_fixup */

ID _forestControllerForBridge(ID param_1)

{
  bool bVar1;
  ulong uVar2;
  ID self;
  SEL op;
  long lVar3;
  ulong local_160;
  ulong local_158;
  ID local_130;
  undefined1 auStack_118 [8];
  long local_110;
  long *local_108;
  undefined8 local_d8;
  bool local_c9;
  ID local_c8;
  ID local_c0;
  ID local_b8;
  ID local_b0;
  undefined1 auStack_a8 [128];
  long local_28;
  
  local_28 = *(long *)PTR____stack_chk_guard_00124230;
  local_b8 = param_1;
  uVar2 = _objc_opt_respondsToSelector(param_1,PTR_s_contentView_0013f7e8);
  local_c9 = false;
  bVar1 = (uVar2 & 1) == 0;
  if (bVar1) {
    local_130 = 0;
  }
  else {
    local_130 = _objc_msgSend(local_b8,PTR_s_contentView_0013f7e8);
    local_c8 = local_130;
  }
  local_c9 = !bVar1;
  local_c0 = (*(code *)PTR__objc_retain_00124190)(local_130);
  if ((local_c9 & 1U) != 0) {
    (*(code *)PTR__objc_release_00124188)(local_c8);
  }
  _memset(auStack_118,0,0x40);
  self = (*(code *)PTR__objc_retain_00124190)(&PTR__OBJC_CLASS___NSConstantArray_00139178);
  local_158 = NSConstantArray::countByEnumeratingWithState_objects_count_
                        (self,auStack_118,auStack_a8,0x10);
  if (local_158 != 0) {
    lVar3 = *local_108;
    local_160 = 0;
    do {
      do {
        if (*local_108 - lVar3 != 0) {
          _objc_enumerationMutation(*local_108 - lVar3,self);
        }
        local_d8 = *(undefined8 *)(local_110 + local_160 * 8);
        op = (SEL)_NSSelectorFromString(local_d8);
        uVar2 = _objc_opt_respondsToSelector(local_c0,op);
        if ((uVar2 & 1) != 0) {
          local_b0 = _objc_msgSend(local_c0,op);
          bVar1 = true;
          goto LAB_0003c2fc;
        }
        local_160 = local_160 + 1;
      } while (local_160 < local_158);
      local_158 = NSConstantArray::countByEnumeratingWithState_objects_count_
                            (self,auStack_118,auStack_a8,0x10);
      local_160 = 0;
    } while (local_158 != 0);
  }
  bVar1 = false;
LAB_0003c2fc:
  (*(code *)PTR__objc_release_00124188)(self);
  if (!bVar1) {
    local_b0 = 0;
  }
  local_c0 = 0;
  local_b8 = 0;
  if (*(long *)PTR____stack_chk_guard_00124230 - local_28 != 0) {
                    /* WARNING: Subroutine does not return */
    ___stack_chk_fail(*(long *)PTR____stack_chk_guard_00124230 - local_28);
  }
  return local_b0;
}

