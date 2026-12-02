
/* WARNING: Function: _objc_retainAutoreleasedReturnValue replaced with injection:
   _objc_retain_fixup */
/* WARNING: Function: _objc_storeStrong replaced with injection: _objc_store_fixup */
/* WARNING: Function: _objc_retainAutoreleaseReturnValue replaced with injection: _objc_retain_fixup
    */
/* Function Stack Size: 0x10 bytes */

ID AntForestManager::friendsRank(ID param_1,SEL param_2)

{
  undefined *self;
  uint uVar1;
  ID IVar2;
  undefined8 uVar3;
  ID IVar4;
  undefined8 local_88;
  ID local_80;
  ID local_68;
  undefined8 local_60;
  ID local_58;
  SEL local_50;
  ID local_48;
  undefined8 local_40;
  undefined8 local_38;
  undefined8 local_30;
  long local_28;
  
  local_28 = *(long *)PTR____stack_chk_guard_00124230;
  local_50 = param_2;
  local_48 = param_1;
  if ((*(long *)(param_1 + 0x30) == 0) ||
     (IVar2 = objc_stub::count(*(ID *)(param_1 + 0x30)), IVar2 == 0)) {
    if (*(long *)(local_48 + 0x30) == 0) {
      IVar2 = NSMutableDictionary::dictionary((ID)PTR__OBJC_CLASS___NSMutableDictionary_00141868);
      uVar3 = *(undefined8 *)(local_48 + 0x30);
      *(ID *)(local_48 + 0x30) = IVar2;
      (*(code *)PTR__objc_release_00124188)(uVar3);
    }
    IVar2 = NSUserDefaults::standardUserDefaults((ID)PTR__OBJC_CLASS___NSUserDefaults_001416c8);
    local_58 = NSUserDefaults::objectForKey_(IVar2,&cf_cachedFriendsRank);
    (*(code *)PTR__objc_release_00124188)(IVar2);
    self = PTR__OBJC_CLASS___NSSet_00141878;
    if (local_58 != 0) {
      local_60 = 0;
      local_40 = _objc_opt_class(PTR__OBJC_CLASS___NSDictionary_00141748);
      local_38 = _objc_opt_class(PTR__OBJC_CLASS___NSString_001416d0);
      local_30 = _objc_opt_class(PTR__OBJC_CLASS___NSNumber_001417d0);
      IVar2 = NSArray::arrayWithObjects_count_((ID)PTR__OBJC_CLASS___NSArray_001416f8,&local_40,3);
      local_68 = NSSet::setWithArray_((ID)self);
      (*(code *)PTR__objc_release_00124188)(IVar2);
      local_88 = local_60;
      local_80 = NSKeyedUnarchiver::unarchivedObjectOfClasses_fromData_error_
                           ((ID)PTR__OBJC_CLASS___NSKeyedUnarchiver_00141880,local_68,local_58,
                            &local_88);
      local_60 = local_88;
      if (local_80 == 0) {
        IVar4 = NSKeyedUnarchiver::unarchiveObjectWithData_
                          ((ID)PTR__OBJC_CLASS___NSKeyedUnarchiver_00141880,local_58);
        IVar2 = local_80;
        local_80 = IVar4;
        (*(code *)PTR__objc_release_00124188)(IVar2);
      }
      IVar2 = local_80;
      uVar3 = _objc_opt_class(PTR__OBJC_CLASS___NSDictionary_00141748);
      uVar1 = _objc_opt_isKindOfClass(IVar2,uVar3);
      if (((uVar1 & 1) != 0) && (IVar2 = objc_stub::count(local_80), IVar2 != 0)) {
        objc_stub::addEntriesFromDictionary_(*(ID *)(local_48 + 0x30),local_80);
      }
      local_80 = 0;
      local_68 = 0;
      local_60 = 0;
    }
    local_58 = 0;
  }
  if (*(long *)PTR____stack_chk_guard_00124230 - local_28 != 0) {
                    /* WARNING: Subroutine does not return */
    ___stack_chk_fail(*(long *)PTR____stack_chk_guard_00124230 - local_28);
  }
  return *(ID *)(local_48 + 0x30);
}

