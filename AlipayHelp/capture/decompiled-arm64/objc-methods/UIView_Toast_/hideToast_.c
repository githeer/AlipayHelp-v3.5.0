
/* WARNING: Function: _objc_storeStrong replaced with injection: _objc_store_fixup */
/* WARNING: Function: _objc_retainAutoreleasedReturnValue replaced with injection:
   _objc_retain_fixup */

void __UIView_Toast__hideToast__(ID param_1,undefined8 param_2,long param_3)

{
  ID self;
  ID IVar1;
  uint local_3c;
  
  local_3c = 1;
  if (param_3 != 0) {
    self = objc_stub::cs_activeToasts(param_1);
    IVar1 = objc_stub::containsObject_(self,param_3);
    local_3c = (uint)IVar1 ^ 1;
    (*(code *)PTR__objc_release_00124188)(self);
  }
  if ((local_3c & 1) == 0) {
    objc_stub::cs_hideToast_(param_1,param_3);
  }
  return;
}

