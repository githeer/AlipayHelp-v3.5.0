
/* WARNING: Function: _objc_retainAutoreleasedReturnValue replaced with injection:
   _objc_retain_fixup */
/* WARNING: Function: _objc_storeStrong replaced with injection: _objc_store_fixup */
/* WARNING: Function: _objc_autoreleaseReturnValue replaced with injection: _objc_retain_fixup */

undefined8 __UIView_Toast__cs_activeToasts_(undefined8 param_1)

{
  undefined8 uVar1;
  long local_28;
  
  local_28 = _objc_getAssociatedObject(param_1,&_CSToastActiveKey);
  if (local_28 == 0) {
    local_28 = _objc_alloc_init(PTR__OBJC_CLASS___NSMutableArray_00141730);
    (*(code *)PTR__objc_release_00124188)(0);
    _objc_setAssociatedObject(param_1,&_CSToastActiveKey,local_28,1);
  }
  uVar1 = (*(code *)PTR__objc_retain_00124190)(local_28);
  return uVar1;
}

