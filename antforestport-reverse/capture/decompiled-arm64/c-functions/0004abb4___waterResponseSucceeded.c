
/* WARNING: Function: _objc_storeStrong replaced with injection: _objc_store_fixup */
/* WARNING: Function: _objc_retainAutoreleasedReturnValue replaced with injection:
   _objc_retain_fixup */

bool _waterResponseSucceeded(undefined8 param_1)

{
  ID IVar1;
  ulong uVar2;
  undefined8 uVar3;
  ID IVar4;
  bool local_11;
  
  IVar1 = _waterFindValue(param_1,&cf_success,0);
  uVar2 = _objc_opt_respondsToSelector(IVar1,PTR_s_boolValue_0013f638);
  if (((uVar2 & 1) == 0) || (IVar1 = objc_stub::boolValue(IVar1), (IVar1 & 1) == 0)) {
    IVar1 = _waterFindValue(param_1,&cf_resultCode,0);
    uVar3 = _objc_opt_class(PTR__OBJC_CLASS___NSString_001416d0);
    uVar2 = _objc_opt_isKindOfClass(IVar1,uVar3);
    if (((uVar2 & 1) == 0) ||
       (IVar4 = objc_stub::caseInsensitiveCompare_(IVar1,&cf_SUCCESS), IVar4 != 0)) {
      IVar4 = _waterFindValue(param_1,&cf_result,0);
      (*(code *)PTR__objc_release_00124188)(IVar1);
      uVar2 = _objc_opt_respondsToSelector(IVar4,PTR_s_integerValue_0013fd28);
      local_11 = false;
      if ((uVar2 & 1) != 0) {
        IVar1 = objc_stub::integerValue(IVar4);
        local_11 = IVar1 == 1;
      }
    }
    else {
      local_11 = true;
    }
  }
  else {
    local_11 = true;
  }
  return local_11;
}

