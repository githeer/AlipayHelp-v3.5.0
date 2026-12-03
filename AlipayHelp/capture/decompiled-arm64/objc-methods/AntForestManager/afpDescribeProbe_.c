
/* WARNING: Function: _objc_storeStrong replaced with injection: _objc_store_fixup */
/* WARNING: Function: _objc_retainAutoreleasedReturnValue replaced with injection:
   _objc_retain_fixup */
/* WARNING: Function: _objc_autoreleaseReturnValue replaced with injection: _objc_retain_fixup */
/* Function Stack Size: 0x18 bytes */

ID AntForestManager::afpDescribeProbe_(ID param_1,SEL param_2,ID param_3)

{
  ID IVar1;
  ID IVar2;
  ID IVar3;
  long lVar4;
  cfstringStruct *local_1b0;
  ulong local_180;
  ulong local_178;
  cfstringStruct *local_140;
  undefined1 auStack_120 [8];
  long local_118;
  long *local_110;
  ID local_e0;
  ID local_d8;
  ID local_d0;
  ID local_c8;
  SEL local_c0;
  ID local_b8;
  ID local_b0;
  undefined1 auStack_a8 [128];
  long local_28;
  
  local_28 = *(long *)PTR____stack_chk_guard_00124230;
  local_c8 = param_3;
  local_c0 = param_2;
  local_b8 = param_1;
  local_d0 = objc_stub::componentsSeparatedByString_(param_3,&cf_newline_s_);
  local_d8 = NSMutableArray::array((ID)PTR__OBJC_CLASS___NSMutableArray_00141730);
  _memset(auStack_120,0,0x40);
  IVar1 = (*(code *)PTR__objc_retain_00124190)(local_d0);
  local_178 = objc_stub::countByEnumeratingWithState_objects_count_
                        (IVar1,auStack_120,auStack_a8,0x10);
  if (local_178 != 0) {
    lVar4 = *local_110;
    local_180 = 0;
    do {
      do {
        if (*local_110 - lVar4 != 0) {
          _objc_enumerationMutation(*local_110 - lVar4,IVar1);
        }
        local_e0 = *(ID *)(local_118 + local_180 * 8);
        IVar2 = objc_stub::rangeOfString_(local_e0,&cf__);
        IVar3 = local_d8;
        if (IVar2 != 0x7fffffffffffffff) {
          IVar2 = objc_stub::substringToIndex_(local_e0,IVar2);
          objc_stub::addObject_(IVar3);
          (*(code *)PTR__objc_release_00124188)(IVar2);
        }
        IVar3 = objc_stub::count(local_d8);
        if (2 < IVar3) goto LAB_00064e30;
        local_180 = local_180 + 1;
      } while (local_180 < local_178);
      local_178 = objc_stub::countByEnumeratingWithState_objects_count_
                            (IVar1,auStack_120,auStack_a8,0x10);
      local_180 = 0;
    } while (local_178 != 0);
  }
LAB_00064e30:
  (*(code *)PTR__objc_release_00124188)(IVar1);
  IVar1 = objc_stub::count(local_d8);
  if (IVar1 == 0) {
    local_1b0 = &cf__gw;
  }
  else {
    local_1b0 = (cfstringStruct *)objc_stub::componentsJoinedByString_(local_d8,&cf__);
    local_140 = local_1b0;
  }
  local_b0 = (*(code *)PTR__objc_retain_00124190)(local_1b0);
  if (IVar1 != 0) {
    (*(code *)PTR__objc_release_00124188)(local_140);
  }
  local_d8 = 0;
  local_d0 = 0;
  local_c8 = 0;
  if (*(long *)PTR____stack_chk_guard_00124230 - local_28 != 0) {
                    /* WARNING: Subroutine does not return */
    ___stack_chk_fail(*(long *)PTR____stack_chk_guard_00124230 - local_28);
  }
  return local_b0;
}

