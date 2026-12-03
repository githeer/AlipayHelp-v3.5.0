
/* WARNING: Function: _objc_storeStrong replaced with injection: _objc_store_fixup */
/* WARNING: Function: _objc_retainAutoreleasedReturnValue replaced with injection:
   _objc_retain_fixup */

void __UIView_Toast__cs_hideToast_fromTap__
               (undefined8 param_1,undefined8 param_2,undefined8 param_3,undefined1 param_4)

{
  undefined *self;
  ID self_00;
  undefined8 extraout_d0;
  undefined *local_70;
  undefined4 local_68;
  undefined4 local_64;
  code *local_60;
  undefined *local_58;
  undefined8 local_50;
  ID local_48;
  undefined1 local_39;
  undefined8 local_38;
  undefined8 local_30;
  undefined8 local_28;
  
  local_39 = param_4;
  local_38 = param_3;
  local_30 = param_2;
  local_28 = param_1;
  local_48 = _objc_getAssociatedObject(param_3,&_CSToastTimerKey);
  objc_stub::invalidate(local_48);
  self = PTR__OBJC_CLASS___UIView_00141700;
  self_00 = objc_stub::sharedStyle((ID)PTR_CSToastManager_00141978);
  objc_stub::fadeDuration(self_00);
  local_70 = PTR___NSConcreteStackBlock_00124210;
  local_68 = 0xc2000000;
  local_64 = 0;
  local_60 = ___38__UIView_Toast__cs_hideToast_fromTap___block_invoke;
  local_58 = &___block_descriptor_40_e8_32s_e5_v8__0l;
  local_50 = (*(code *)PTR__objc_retain_00124190)(local_38);
  (*(code *)PTR__objc_retain_00124190)(local_38);
  (*(code *)PTR__objc_retain_00124190)(local_28);
  UIView::animateWithDuration_delay_options_animations_completion_
            ((ID)self,extraout_d0,0,0x10004,&local_70);
  (*(code *)PTR__objc_release_00124188)(self_00);
  return;
}

