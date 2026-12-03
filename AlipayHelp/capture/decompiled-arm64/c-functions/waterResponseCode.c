
/* WARNING: Function: _objc_storeStrong replaced with injection: _objc_store_fixup */
/* WARNING: Function: _objc_retainAutoreleasedReturnValue replaced with injection:
   _objc_retain_fixup */
/* WARNING: Function: _objc_autoreleaseReturnValue replaced with injection: _objc_retain_fixup */

undefined8 _waterResponseCode(undefined8 param_1)

{
  bool bVar1;
  ID self;
  undefined8 uVar2;
  ulong uVar3;
  cfstringStruct *local_48;
  cfstringStruct *local_30;
  
  self = _waterFindValue(param_1,&cf_resultCode,0);
  uVar2 = _objc_opt_class(PTR__OBJC_CLASS___NSString_001416d0);
  uVar3 = _objc_opt_isKindOfClass(self,uVar2);
  bVar1 = (uVar3 & 1) == 0;
  if (bVar1) {
    local_48 = &cf___;
  }
  else {
    local_48 = (cfstringStruct *)objc_stub::uppercaseString(self);
    local_30 = local_48;
  }
  uVar2 = (*(code *)PTR__objc_retain_00124190)(local_48);
  if (!bVar1) {
    (*(code *)PTR__objc_release_00124188)(local_30);
  }
  return uVar2;
}

