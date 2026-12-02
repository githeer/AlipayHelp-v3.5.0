
/* WARNING: Function: _objc_storeStrong replaced with injection: _objc_store_fixup */
/* WARNING: Function: _objc_autoreleaseReturnValue replaced with injection: _objc_retain_fixup */
/* WARNING: Function: _objc_retainAutoreleasedReturnValue replaced with injection:
   _objc_retain_fixup */

undefined8 _findWebViewInController(ID param_1)

{
  ID IVar1;
  SEL op;
  ulong uVar2;
  ID IVar3;
  long lVar4;
  undefined8 uVar5;
  long lVar6;
  ulong local_168;
  ulong local_160;
  undefined1 auStack_110 [8];
  long local_108;
  long *local_100;
  undefined8 local_d0;
  undefined *local_c8;
  uint local_bc;
  ID local_b8;
  undefined8 local_b0;
  undefined1 auStack_a8 [128];
  long local_28;
  
  local_28 = *(long *)PTR____stack_chk_guard_00124230;
  if (param_1 == 0) {
    local_b0 = 0;
    local_bc = 1;
    goto LAB_0003e46c;
  }
  local_c8 = PTR_s_evaluateJavaScript_completionHan_00141670;
  local_b8 = param_1;
  _memset(auStack_110,0,0x40);
  IVar1 = (*(code *)PTR__objc_retain_00124190)(&PTR__OBJC_CLASS___NSConstantArray_00139208);
  local_160 = NSConstantArray::countByEnumeratingWithState_objects_count_
                        (IVar1,auStack_110,auStack_a8,0x10);
  if (local_160 != 0) {
    lVar6 = *local_100;
    local_168 = 0;
    do {
      do {
        if (*local_100 - lVar6 != 0) {
          _objc_enumerationMutation(*local_100 - lVar6,IVar1);
        }
        local_d0 = *(undefined8 *)(local_108 + local_168 * 8);
        op = (SEL)_NSSelectorFromString(local_d0);
        uVar2 = _objc_opt_respondsToSelector(local_b8,op);
        if ((uVar2 & 1) != 0) {
          IVar3 = _objc_msgSend(local_b8,op);
          if ((IVar3 == 0) ||
             (uVar2 = _objc_opt_respondsToSelector(IVar3,local_c8), (uVar2 & 1) == 0)) {
            uVar5 = _objc_opt_class(PTR__OBJC_CLASS___UIView_00141700);
            uVar2 = _objc_opt_isKindOfClass(IVar3,uVar5);
            if ((uVar2 & 1) != 0) {
              lVar4 = _findWebViewRecursively(IVar3,local_c8);
              if (lVar4 != 0) {
                local_b0 = (*(code *)PTR__objc_retain_00124190)(lVar4);
              }
              local_bc = (uint)(lVar4 != 0);
              if (local_bc != 0) goto LAB_0003e2dc;
            }
            local_bc = 0;
          }
          else {
            local_b0 = (*(code *)PTR__objc_retain_00124190)(IVar3);
            local_bc = 1;
          }
LAB_0003e2dc:
          if (local_bc != 0) goto LAB_0003e354;
        }
        local_168 = local_168 + 1;
      } while (local_168 < local_160);
      local_160 = NSConstantArray::countByEnumeratingWithState_objects_count_
                            (IVar1,auStack_110,auStack_a8,0x10);
      local_168 = 0;
    } while (local_160 != 0);
  }
  local_bc = 0;
LAB_0003e354:
  (*(code *)PTR__objc_release_00124188)(IVar1);
  if (local_bc != 0) goto LAB_0003e46c;
  uVar2 = _objc_opt_respondsToSelector(local_b8,PTR_s_view_00140eb0);
  if ((uVar2 & 1) != 0) {
    IVar1 = _objc_msgSend(local_b8,PTR_s_view_00140eb0);
    uVar5 = _objc_opt_class(PTR__OBJC_CLASS___UIView_00141700);
    uVar2 = _objc_opt_isKindOfClass(IVar1,uVar5);
    if ((uVar2 & 1) == 0) {
LAB_0003e438:
      local_bc = 0;
    }
    else {
      lVar6 = _findWebViewRecursively(IVar1,local_c8);
      if (lVar6 != 0) {
        local_b0 = (*(code *)PTR__objc_retain_00124190)(lVar6);
      }
      local_bc = (uint)(lVar6 != 0);
      if (local_bc == 0) goto LAB_0003e438;
    }
    if (local_bc != 0) goto LAB_0003e46c;
  }
  local_b0 = 0;
  local_bc = 1;
LAB_0003e46c:
  local_b8 = 0;
  if (*(long *)PTR____stack_chk_guard_00124230 - local_28 != 0) {
                    /* WARNING: Subroutine does not return */
    ___stack_chk_fail(*(long *)PTR____stack_chk_guard_00124230 - local_28);
  }
  return local_b0;
}

