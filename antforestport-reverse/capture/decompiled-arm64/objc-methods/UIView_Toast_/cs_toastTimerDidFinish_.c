
/* WARNING: Function: _objc_storeStrong replaced with injection: _objc_store_fixup */
/* WARNING: Function: _objc_retainAutoreleasedReturnValue replaced with injection:
   _objc_retain_fixup */

void __UIView_Toast__cs_toastTimerDidFinish__(ID param_1,undefined8 param_2,ID param_3)

{
  ID IVar1;
  
  IVar1 = objc_stub::userInfo(param_3);
  objc_stub::cs_hideToast_(param_1);
  (*(code *)PTR__objc_release_00124188)(IVar1);
  return;
}

