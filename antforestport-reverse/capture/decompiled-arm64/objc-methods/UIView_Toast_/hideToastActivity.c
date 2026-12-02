
/* WARNING: Function: _objc_retainAutoreleasedReturnValue replaced with injection:
   _objc_retain_fixup */
/* WARNING: Function: _objc_storeStrong replaced with injection: _objc_store_fixup */

void __UIView_Toast__hideToastActivity_(undefined8 param_1,undefined8 param_2)

{
  undefined *puVar1;
  undefined *self;
  ID self_00;
  undefined8 extraout_d0;
  undefined *local_80;
  undefined4 local_78;
  undefined4 local_74;
  code *local_70;
  undefined *local_68;
  undefined8 local_60;
  undefined8 local_58;
  undefined *local_50;
  undefined4 local_48;
  undefined4 local_44;
  code *local_40;
  undefined *local_38;
  undefined8 local_30;
  long local_28;
  undefined8 local_20;
  undefined8 local_18;
  
  local_20 = param_2;
  local_18 = param_1;
  local_28 = _objc_getAssociatedObject(param_1,&_CSToastActivityViewKey);
  self = PTR__OBJC_CLASS___UIView_00141700;
  if (local_28 != 0) {
    self_00 = objc_stub::sharedStyle((ID)PTR_CSToastManager_00141978);
    objc_stub::fadeDuration(self_00);
    puVar1 = PTR___NSConcreteStackBlock_00124210;
    local_50 = PTR___NSConcreteStackBlock_00124210;
    local_48 = 0xc2000000;
    local_44 = 0;
    local_40 = ___34__UIView_Toast__hideToastActivity__block_invoke;
    local_38 = &___block_descriptor_40_e8_32s_e5_v8__0l;
    local_30 = (*(code *)PTR__objc_retain_00124190)(local_28);
    local_80 = puVar1;
    local_78 = 0xc2000000;
    local_74 = 0;
    local_70 = ___34__UIView_Toast__hideToastActivity__block_invoke_2;
    local_68 = &___block_descriptor_48_e8_32s40s_e8_v12__0B8l;
    local_60 = (*(code *)PTR__objc_retain_00124190)(local_28);
    local_58 = (*(code *)PTR__objc_retain_00124190)(local_18);
    UIView::animateWithDuration_delay_options_animations_completion_
              ((ID)self,extraout_d0,0,0x10004,&local_50,&local_80);
    (*(code *)PTR__objc_release_00124188)(self_00);
  }
  return;
}

