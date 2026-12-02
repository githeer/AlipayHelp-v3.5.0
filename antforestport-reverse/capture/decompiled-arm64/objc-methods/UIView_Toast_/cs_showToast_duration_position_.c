
/* WARNING: Function: _objc_storeStrong replaced with injection: _objc_store_fixup */
/* WARNING: Function: _objc_retainAutoreleasedReturnValue replaced with injection:
   _objc_retain_fixup */

void __UIView_Toast__cs_showToast_duration_position__
               (undefined8 param_1,undefined8 param_2,ID param_3,undefined8 param_4,ID param_5,
               undefined8 param_6)

{
  undefined *puVar1;
  undefined *self;
  ID IVar2;
  undefined8 extraout_d0;
  undefined8 extraout_d0_00;
  undefined *local_d8;
  undefined4 local_d0;
  undefined4 local_cc;
  code *local_c8;
  undefined *local_c0;
  undefined8 local_b8;
  undefined8 local_b0;
  undefined8 local_a8;
  undefined *local_a0;
  undefined4 local_98;
  undefined4 local_94;
  code *local_90;
  undefined *local_88;
  undefined8 local_80;
  ID local_78;
  undefined8 uStack_68;
  undefined8 uStack_50;
  undefined8 local_48;
  undefined8 local_40;
  ID local_38;
  undefined8 local_30;
  ID local_28;
  
  local_48 = param_6;
  local_40 = param_1;
  local_38 = param_5;
  local_30 = param_4;
  local_28 = param_3;
  objc_stub::cs_centerPointForPosition_withToast_(param_3,param_6,param_5);
  uStack_68 = param_2;
  uStack_50 = param_2;
  objc_stub::setCenter_(local_38,extraout_d0,param_2);
  objc_stub::setAlpha_(local_38,0);
  IVar2 = objc_stub::isTapToDismissEnabled((ID)PTR_CSToastManager_00141978);
  if ((IVar2 & 1) != 0) {
    IVar2 = _objc_alloc(PTR__OBJC_CLASS___UITapGestureRecognizer_00141980);
    local_78 = UITapGestureRecognizer::initWithTarget_action_
                         (IVar2,local_28,PTR_s_cs_handleToastTapped__00141698);
    objc_stub::addGestureRecognizer_(local_38,local_78);
    objc_stub::setUserInteractionEnabled_(local_38,1);
    objc_stub::setExclusiveTouch_(local_38,1);
    local_78 = 0;
  }
  IVar2 = objc_stub::cs_activeToasts(local_28);
  objc_stub::addObject_(IVar2,local_38);
  (*(code *)PTR__objc_release_00124188)(IVar2);
  objc_stub::addSubview_(local_28,local_38);
  self = PTR__OBJC_CLASS___UIView_00141700;
  IVar2 = objc_stub::sharedStyle((ID)PTR_CSToastManager_00141978);
  objc_stub::fadeDuration(IVar2);
  puVar1 = PTR___NSConcreteStackBlock_00124210;
  local_a0 = PTR___NSConcreteStackBlock_00124210;
  local_98 = 0xc2000000;
  local_94 = 0;
  local_90 = ___48__UIView_Toast__cs_showToast_duration_position___block_invoke;
  local_88 = &___block_descriptor_40_e8_32s_e5_v8__0l;
  local_80 = (*(code *)PTR__objc_retain_00124190)(local_38);
  local_d8 = puVar1;
  local_d0 = 0xc2000000;
  local_cc = 0;
  local_c8 = ___48__UIView_Toast__cs_showToast_duration_position___block_invoke_23;
  local_c0 = &___block_descriptor_56_e8_32s40s_e8_v12__0B8l;
  local_a8 = local_40;
  local_b8 = (*(code *)PTR__objc_retain_00124190)(local_28);
  local_b0 = (*(code *)PTR__objc_retain_00124190)(local_38);
  UIView::animateWithDuration_delay_options_animations_completion_
            ((ID)self,extraout_d0_00,0,0x20002,&local_a0,&local_d8);
  (*(code *)PTR__objc_release_00124188)(IVar2);
  return;
}

