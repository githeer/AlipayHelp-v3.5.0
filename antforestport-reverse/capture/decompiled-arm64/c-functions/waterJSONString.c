
/* WARNING: Function: _objc_storeStrong replaced with injection: _objc_store_fixup */
/* WARNING: Function: _objc_retainAutoreleasedReturnValue replaced with injection:
   _objc_retain_fixup */
/* WARNING: Function: _objc_autoreleaseReturnValue replaced with injection: _objc_retain_fixup */

undefined8 _waterJSONString(undefined8 param_1)

{
  ID IVar1;
  ID self;
  undefined8 uVar2;
  ID local_50;
  ID local_30;
  
  IVar1 = NSJSONSerialization::dataWithJSONObject_options_error_
                    ((ID)PTR__OBJC_CLASS___NSJSONSerialization_001418c8,param_1,0,0);
  if (IVar1 == 0) {
    local_50 = 0;
  }
  else {
    self = _objc_alloc(PTR__OBJC_CLASS___NSString_001416d0);
    local_50 = NSString::initWithData_encoding_(self,IVar1,4);
    local_30 = local_50;
  }
  uVar2 = (*(code *)PTR__objc_retain_00124190)(local_50);
  if (IVar1 != 0) {
    (*(code *)PTR__objc_release_00124188)(local_30);
  }
  return uVar2;
}

