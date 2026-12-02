
/* WARNING: Function: _objc_storeStrong replaced with injection: _objc_store_fixup */
/* WARNING: Function: _objc_autoreleaseReturnValue replaced with injection: _objc_retain_fixup */
/* WARNING: Function: _objc_retainAutoreleasedReturnValue replaced with injection:
   _objc_retain_fixup */
/* Function Stack Size: 0x18 bytes */

ID AntForestManager::afpOrchardTaobaoData_(ID param_1,SEL param_2,ID param_3)

{
  undefined8 uVar1;
  ulong uVar2;
  ID IVar3;
  undefined8 uVar4;
  ID local_88;
  ID local_58;
  ID local_18;
  
  uVar1 = _objc_opt_class(PTR__OBJC_CLASS___NSDictionary_00141748);
  uVar2 = _objc_opt_isKindOfClass(param_3,uVar1);
  if ((uVar2 & 1) == 0) {
    local_18 = 0;
  }
  else {
    IVar3 = afpFindValueForKey_inObject_depth_(param_1,0x12ca78,param_3,0);
    uVar1 = _objc_opt_class(PTR__OBJC_CLASS___NSDictionary_00141748);
    uVar2 = _objc_opt_isKindOfClass(IVar3,uVar1);
    if ((uVar2 & 1) == 0) {
      uVar1 = _objc_opt_class(PTR__OBJC_CLASS___NSString_001416d0);
      uVar2 = _objc_opt_isKindOfClass(IVar3,uVar1);
      if ((uVar2 & 1) != 0) {
        IVar3 = objc_stub::dataUsingEncoding_(IVar3,4);
        if (IVar3 == 0) {
          local_88 = 0;
        }
        else {
          local_88 = NSJSONSerialization::JSONObjectWithData_options_error_
                               ((ID)PTR__OBJC_CLASS___NSJSONSerialization_001418c8,IVar3,0,0);
          local_58 = local_88;
        }
        uVar1 = (*(code *)PTR__objc_retain_00124190)(local_88);
        if (IVar3 != 0) {
          (*(code *)PTR__objc_release_00124188)(local_58);
        }
        uVar4 = _objc_opt_class(PTR__OBJC_CLASS___NSDictionary_00141748);
        uVar2 = _objc_opt_isKindOfClass(uVar1,uVar4);
        if ((uVar2 & 1) != 0) {
          IVar3 = (*(code *)PTR__objc_retain_00124190)(uVar1);
          return IVar3;
        }
      }
      local_18 = 0;
    }
    else {
      local_18 = (*(code *)PTR__objc_retain_00124190)(IVar3);
    }
  }
  return local_18;
}

