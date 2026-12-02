
/* WARNING: Function: _objc_storeStrong replaced with injection: _objc_store_fixup */
/* WARNING: Function: _objc_retainAutoreleasedReturnValue replaced with injection:
   _objc_retain_fixup */

byte _waterResponseInsufficient(undefined8 param_1)

{
  ID self;
  ID IVar1;
  undefined8 uVar2;
  ulong uVar3;
  ID IVar4;
  long lVar5;
  ulong local_148;
  ulong local_140;
  int local_10c;
  undefined1 auStack_100 [8];
  long local_f8;
  long *local_f0;
  undefined8 local_c0;
  undefined8 local_b8;
  byte local_a9;
  undefined1 auStack_a8 [128];
  long local_28;
  
  local_28 = *(long *)PTR____stack_chk_guard_00124230;
  local_b8 = param_1;
  _memset(auStack_100,0,0x40);
  self = (*(code *)PTR__objc_retain_00124190)(&PTR__OBJC_CLASS___NSConstantArray_001394c0);
  local_140 = NSConstantArray::countByEnumeratingWithState_objects_count_
                        (self,auStack_100,auStack_a8,0x10);
  if (local_140 != 0) {
    lVar5 = *local_f0;
    local_148 = 0;
    do {
      do {
        if (*local_f0 - lVar5 != 0) {
          _objc_enumerationMutation(*local_f0 - lVar5,self);
        }
        local_c0 = *(undefined8 *)(local_f8 + local_148 * 8);
        IVar1 = _waterFindValue(local_b8,local_c0,0);
        uVar2 = _objc_opt_class(PTR__OBJC_CLASS___NSString_001416d0);
        uVar3 = _objc_opt_isKindOfClass(IVar1,uVar2);
        if ((uVar3 & 1) == 0) {
          local_10c = 3;
        }
        else {
          IVar1 = objc_stub::lowercaseString(IVar1);
          IVar4 = objc_stub::containsString_(IVar1,&cf_insufficient);
          if (((((IVar4 & 1) == 0) &&
               (IVar4 = objc_stub::containsString_(IVar1,&cf_notenough), (IVar4 & 1) == 0)) &&
              (IVar4 = objc_stub::containsString_(IVar1,&cf_N), (IVar4 & 1) == 0)) &&
             (IVar1 = objc_stub::containsString_(IVar1,&cf_NY), (IVar1 & 1) == 0)) {
            local_10c = 0;
          }
          else {
            local_a9 = 1;
            local_10c = 1;
          }
        }
        if ((local_10c != 0) && (local_10c != 3)) goto LAB_0004e454;
        local_148 = local_148 + 1;
      } while (local_148 < local_140);
      local_140 = NSConstantArray::countByEnumeratingWithState_objects_count_
                            (self,auStack_100,auStack_a8,0x10);
      local_148 = 0;
    } while (local_140 != 0);
  }
  local_10c = 0;
LAB_0004e454:
  (*(code *)PTR__objc_release_00124188)(self);
  if (local_10c == 0) {
    local_a9 = 0;
  }
  local_b8 = 0;
  if (*(long *)PTR____stack_chk_guard_00124230 - local_28 != 0) {
                    /* WARNING: Subroutine does not return */
    ___stack_chk_fail(*(long *)PTR____stack_chk_guard_00124230 - local_28);
  }
  return local_a9 & 1;
}

