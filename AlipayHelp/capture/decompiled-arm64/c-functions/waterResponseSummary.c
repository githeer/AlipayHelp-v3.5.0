
/* WARNING: Function: _objc_storeStrong replaced with injection: _objc_store_fixup */
/* WARNING: Function: _objc_retainAutoreleasedReturnValue replaced with injection:
   _objc_retain_fixup */
/* WARNING: Function: _objc_autoreleaseReturnValue replaced with injection: _objc_retain_fixup */
/* WARNING: Restarted to delay deadcode elimination for space: stack */

undefined8 _waterResponseSummary(undefined8 param_1)

{
  bool bVar1;
  ID IVar2;
  ID IVar3;
  undefined8 uVar4;
  ulong uVar5;
  ID IVar6;
  long lVar7;
  cfstringStruct *local_1e8;
  ID local_1c0;
  ulong local_180;
  ulong local_178;
  cfstringStruct *local_140;
  ID local_130;
  undefined1 auStack_108 [8];
  long local_100;
  long *local_f8;
  undefined8 local_c8;
  ID local_c0;
  undefined8 local_b8;
  undefined8 local_b0;
  undefined1 auStack_a8 [128];
  long local_28;
  
  local_28 = *(long *)PTR____stack_chk_guard_00124230;
  local_b8 = param_1;
  local_c0 = NSMutableArray::array((ID)PTR__OBJC_CLASS___NSMutableArray_00141730);
  _memset(auStack_108,0,0x40);
  IVar2 = (*(code *)PTR__objc_retain_00124190)(&PTR__OBJC_CLASS___NSConstantArray_001394a8);
  local_178 = NSConstantArray::countByEnumeratingWithState_objects_count_
                        (IVar2,auStack_108,auStack_a8,0x10);
  if (local_178 != 0) {
    lVar7 = *local_f8;
    local_180 = 0;
    do {
      do {
        if (*local_f8 - lVar7 != 0) {
          _objc_enumerationMutation(*local_f8 - lVar7,IVar2);
        }
        local_c8 = *(undefined8 *)(local_100 + local_180 * 8);
        local_1c0 = _waterFindValue(local_b8,local_c8,0);
        bVar1 = true;
        if (local_1c0 != 0) {
          IVar3 = NSNull::null((ID)PTR__OBJC_CLASS___NSNull_00141910);
          bVar1 = local_1c0 == IVar3;
          (*(code *)PTR__objc_release_00124188)(IVar3);
        }
        if (!bVar1) {
          uVar4 = _objc_opt_class(PTR__OBJC_CLASS___NSString_001416d0);
          uVar5 = _objc_opt_isKindOfClass(local_1c0,uVar4);
          bVar1 = (uVar5 & 1) == 0;
          if (bVar1) {
            local_1c0 = objc_stub::description(local_1c0);
            local_130 = local_1c0;
          }
          IVar3 = (*(code *)PTR__objc_retain_00124190)(local_1c0);
          if (bVar1) {
            (*(code *)PTR__objc_release_00124188)(local_130);
          }
          IVar6 = objc_stub::length(IVar3);
          if (0x4f < IVar6 && IVar6 - 0x50 != 0) {
            IVar6 = objc_stub::substringToIndex_(IVar3,IVar6 - 0x50,0x50);
            objc_stub::stringByAppendingString_(IVar6,&cf__);
            (*(code *)PTR__objc_release_00124188)(IVar3);
            (*(code *)PTR__objc_release_00124188)(IVar6);
          }
          IVar3 = local_c0;
          IVar6 = NSString::stringWithFormat_((ID)PTR__OBJC_CLASS___NSString_001416d0,&cf______);
          objc_stub::addObject_(IVar3);
          (*(code *)PTR__objc_release_00124188)(IVar6);
        }
        local_180 = local_180 + 1;
      } while (local_180 < local_178);
      local_178 = NSConstantArray::countByEnumeratingWithState_objects_count_
                            (IVar2,auStack_108,auStack_a8,0x10);
      local_180 = 0;
    } while (local_178 != 0);
  }
  (*(code *)PTR__objc_release_00124188)(IVar2);
  IVar2 = objc_stub::count(local_c0);
  if (IVar2 == 0) {
    local_1e8 = &cf__gSsr_W_k;
  }
  else {
    local_1e8 = (cfstringStruct *)objc_stub::componentsJoinedByString_(local_c0,&cf_format_s_);
    local_140 = local_1e8;
  }
  local_b0 = (*(code *)PTR__objc_retain_00124190)(local_1e8);
  if (IVar2 != 0) {
    (*(code *)PTR__objc_release_00124188)(local_140);
  }
  local_c0 = 0;
  local_b8 = 0;
  if (*(long *)PTR____stack_chk_guard_00124230 - local_28 != 0) {
                    /* WARNING: Subroutine does not return */
    ___stack_chk_fail(*(long *)PTR____stack_chk_guard_00124230 - local_28);
  }
  return local_b0;
}

