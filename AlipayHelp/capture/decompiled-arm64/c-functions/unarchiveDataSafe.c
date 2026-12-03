
/* WARNING: Function: _objc_storeStrong replaced with injection: _objc_store_fixup */
/* WARNING: Function: _objc_autoreleaseReturnValue replaced with injection: _objc_retain_fixup */
/* WARNING: Function: _objc_retainAutoreleasedReturnValue replaced with injection:
   _objc_retain_fixup */

undefined8 _unarchiveDataSafe(long param_1,undefined8 param_2)

{
  undefined *self;
  uint uVar1;
  ID IVar2;
  ID IVar3;
  ID local_130;
  undefined8 local_88;
  ID local_80;
  ID local_78;
  undefined8 local_70;
  undefined4 local_64;
  undefined8 local_60;
  long local_58;
  undefined8 local_50;
  undefined8 local_48;
  undefined8 local_40;
  undefined8 local_38;
  undefined8 local_30;
  long local_28;
  
  self = PTR__OBJC_CLASS___NSSet_00141878;
  local_28 = *(long *)PTR____stack_chk_guard_00124230;
  local_60 = param_2;
  if (param_1 == 0) {
    local_50 = 0;
  }
  else {
    local_70 = 0;
    local_58 = param_1;
    local_48 = _objc_opt_class(PTR__OBJC_CLASS___NSDictionary_00141748);
    local_40 = _objc_opt_class(PTR__OBJC_CLASS___NSArray_001416f8);
    local_38 = _objc_opt_class(PTR__OBJC_CLASS___NSString_001416d0);
    local_30 = _objc_opt_class(PTR__OBJC_CLASS___NSNumber_001417d0);
    IVar2 = NSArray::arrayWithObjects_count_((ID)PTR__OBJC_CLASS___NSArray_001416f8,&local_48,4);
    local_78 = NSSet::setWithArray_((ID)self);
    (*(code *)PTR__objc_release_00124188)(IVar2);
    local_88 = local_70;
    local_80 = NSKeyedUnarchiver::unarchivedObjectOfClasses_fromData_error_
                         ((ID)PTR__OBJC_CLASS___NSKeyedUnarchiver_00141880,local_78,local_58,
                          &local_88);
    local_70 = local_88;
    if (local_80 == 0) {
      IVar3 = NSKeyedUnarchiver::unarchiveObjectWithData_
                        ((ID)PTR__OBJC_CLASS___NSKeyedUnarchiver_00141880,local_58);
      IVar2 = local_80;
      local_80 = IVar3;
      (*(code *)PTR__objc_release_00124188)(IVar2);
    }
    uVar1 = _objc_opt_isKindOfClass(local_80,local_60);
    if ((uVar1 & 1) == 0) {
      local_130 = 0;
    }
    else {
      local_130 = local_80;
    }
    local_50 = (*(code *)PTR__objc_retain_00124190)(local_130);
    local_80 = 0;
    local_78 = 0;
    local_70 = 0;
  }
  local_64 = 1;
  local_58 = 0;
  if (*(long *)PTR____stack_chk_guard_00124230 - local_28 != 0) {
                    /* WARNING: Subroutine does not return */
    ___stack_chk_fail(*(long *)PTR____stack_chk_guard_00124230 - local_28);
  }
  return local_50;
}

