
/* WARNING: Function: _objc_storeStrong replaced with injection: _objc_store_fixup */
/* WARNING: Function: _objc_retainAutoreleasedReturnValue replaced with injection:
   _objc_retain_fixup */
/* WARNING: Function: _objc_autoreleaseReturnValue replaced with injection: _objc_retain_fixup */
/* Function Stack Size: 0x18 bytes */

ID AntForestManager::intArrToStr_(ID param_1,SEL param_2,ID param_3)

{
  ID IVar1;
  ID IVar2;
  long lVar3;
  ulong local_148;
  ulong local_140;
  undefined1 auStack_110 [8];
  long local_108;
  long *local_100;
  undefined8 local_d0;
  ID local_c8;
  ID local_c0;
  SEL local_b8;
  ID local_b0;
  undefined1 auStack_a8 [128];
  long local_28;
  
  local_28 = *(long *)PTR____stack_chk_guard_00124230;
  local_c0 = param_3;
  local_b8 = param_2;
  local_b0 = param_1;
  local_c8 = NSMutableArray::array((ID)PTR__OBJC_CLASS___NSMutableArray_00141730);
  _memset(auStack_110,0,0x40);
  IVar1 = (*(code *)PTR__objc_retain_00124190)(local_c0);
  local_140 = objc_stub::countByEnumeratingWithState_objects_count_
                        (IVar1,auStack_110,auStack_a8,0x10);
  if (local_140 != 0) {
    lVar3 = *local_100;
    local_148 = 0;
    do {
      do {
        if (*local_100 - lVar3 != 0) {
          _objc_enumerationMutation(*local_100 - lVar3,IVar1);
        }
        local_d0 = *(undefined8 *)(local_108 + local_148 * 8);
        IVar2 = NSString::stringWithFormat_((ID)PTR__OBJC_CLASS___NSString_001416d0,&cf_____);
        objc_stub::addObject_(local_c8,IVar2);
        local_148 = local_148 + 1;
      } while (local_148 < local_140);
      local_140 = objc_stub::countByEnumeratingWithState_objects_count_
                            (IVar1,auStack_110,auStack_a8,0x10);
      local_148 = 0;
    } while (local_140 != 0);
  }
  (*(code *)PTR__objc_release_00124188)(IVar1);
  IVar1 = (*(code *)PTR__objc_retain_00124190)(local_c8);
  local_c8 = 0;
  local_c0 = 0;
  if (*(long *)PTR____stack_chk_guard_00124230 - local_28 != 0) {
                    /* WARNING: Subroutine does not return */
    ___stack_chk_fail(*(long *)PTR____stack_chk_guard_00124230 - local_28);
  }
  return IVar1;
}

