
/* WARNING: Function: _objc_retainAutoreleasedReturnValue replaced with injection:
   _objc_retain_fixup */
/* WARNING: Function: _objc_storeStrong replaced with injection: _objc_store_fixup */
/* WARNING: Function: _objc_autoreleaseReturnValue replaced with injection: _objc_retain_fixup */
/* Function Stack Size: 0x10 bytes */

ID AntForestExtModules::statusSummary(ID param_1,SEL param_2)

{
  ID self;
  ID IVar1;
  ID IVar2;
  long lVar3;
  ulong local_148;
  ulong local_140;
  undefined1 auStack_108 [8];
  long local_100;
  long *local_f8;
  ID local_c8;
  ID local_c0;
  SEL local_b8;
  ID local_b0;
  undefined1 auStack_a8 [128];
  long local_28;
  
  local_28 = *(long *)PTR____stack_chk_guard_00124230;
  local_b8 = param_2;
  local_b0 = param_1;
  local_c0 = NSMutableArray::array((ID)PTR__OBJC_CLASS___NSMutableArray_00141730);
  _memset(auStack_108,0,0x40);
  IVar1 = _AFXExtOrder();
  local_140 = objc_stub::countByEnumeratingWithState_objects_count_
                        (IVar1,auStack_108,auStack_a8,0x10);
  if (local_140 != 0) {
    lVar3 = *local_f8;
    local_148 = 0;
    do {
      do {
        if (*local_f8 - lVar3 != 0) {
          _objc_enumerationMutation(*local_f8 - lVar3,IVar1);
        }
        local_c8 = *(ID *)(local_100 + local_148 * 8);
        titleForModule_((ID)PTR_AntForestExtModules_001418a8,local_c8);
        objc_stub::enabledForModule_(local_b0,local_c8);
        objc_stub::hasBridgeForModule_(local_b0,local_c8);
        self = local_c0;
        IVar2 = NSString::stringWithFormat_((ID)PTR__OBJC_CLASS___NSString_001416d0,&cf_______);
        objc_stub::addObject_(self);
        (*(code *)PTR__objc_release_00124188)(IVar2);
        local_148 = local_148 + 1;
      } while (local_148 < local_140);
      local_140 = objc_stub::countByEnumeratingWithState_objects_count_
                            (IVar1,auStack_108,auStack_a8,0x10);
      local_148 = 0;
    } while (local_140 != 0);
  }
  (*(code *)PTR__objc_release_00124188)(IVar1);
  IVar1 = objc_stub::componentsJoinedByString_(local_c0,&cf__);
  local_c0 = 0;
  if (*(long *)PTR____stack_chk_guard_00124230 - local_28 != 0) {
                    /* WARNING: Subroutine does not return */
    ___stack_chk_fail(*(long *)PTR____stack_chk_guard_00124230 - local_28);
  }
  return IVar1;
}

