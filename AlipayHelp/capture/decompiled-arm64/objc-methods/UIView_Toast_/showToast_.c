
/* WARNING: Function: _objc_storeStrong replaced with injection: _objc_store_fixup */
/* WARNING: Function: _objc_retainAutoreleasedReturnValue replaced with injection:
   _objc_retain_fixup */

void __UIView_Toast__showToast__(ID param_1,undefined8 param_2,undefined8 param_3)

{
  ID IVar1;
  undefined8 extraout_d0;
  
  objc_stub::defaultDuration((ID)PTR_CSToastManager_00141978);
  IVar1 = objc_stub::defaultPosition((ID)PTR_CSToastManager_00141978);
  objc_stub::showToast_duration_position_completion_(param_1,extraout_d0,param_3,IVar1,0);
  (*(code *)PTR__objc_release_00124188)(IVar1);
  return;
}

