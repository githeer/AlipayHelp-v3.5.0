
/* WARNING: Function: _objc_storeStrong replaced with injection: _objc_store_fixup */
/* WARNING: Function: _objc_retainAutoreleasedReturnValue replaced with injection:
   _objc_retain_fixup */

void __UIView_Toast__makeToast_duration_position_title_image_style_completion__
               (undefined8 param_1,ID param_2,undefined8 param_3,undefined8 param_4,
               undefined8 param_5,undefined8 param_6,undefined8 param_7,undefined8 param_8,
               undefined8 param_9)

{
  ID IVar1;
  
  IVar1 = objc_stub::toastViewForMessage_title_image_style_(param_2,param_4,param_6,param_7,param_8)
  ;
  objc_stub::showToast_duration_position_completion_(param_2,param_1,IVar1,param_5,param_9);
  return;
}

