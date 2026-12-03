
/* WARNING: Function: _objc_storeStrong replaced with injection: _objc_store_fixup */
/* WARNING: Function: _objc_retainAutoreleasedReturnValue replaced with injection:
   _objc_retain_fixup */
/* WARNING: Restarted to delay deadcode elimination for space: stack */

void __UIView_Toast__makeToastActivity__
               (undefined1 param_1 [16],double param_2,ID param_3,undefined8 param_4,
               undefined8 param_5)

{
  undefined *self;
  ID IVar1;
  ID IVar2;
  ID self_00;
  double extraout_d0;
  undefined8 extraout_d0_00;
  undefined8 extraout_d0_01;
  double extraout_d0_02;
  undefined8 extraout_d0_03;
  undefined8 extraout_d0_04;
  undefined8 extraout_d0_05;
  undefined8 uVar3;
  undefined8 uVar4;
  double dVar5;
  double dVar6;
  undefined *local_178;
  undefined4 local_170;
  undefined4 local_16c;
  code *local_168;
  undefined *local_160;
  undefined8 local_158;
  undefined8 local_150;
  double dStack_148;
  undefined8 local_130;
  double local_120;
  undefined8 local_110;
  double local_100;
  undefined8 local_f8;
  double dStack_f0;
  ID local_e8;
  undefined8 local_d0;
  undefined8 uStack_c8;
  undefined8 uStack_a0;
  double local_90;
  double local_80;
  undefined8 local_78;
  undefined8 local_70;
  double local_60;
  ID local_58;
  ID local_50;
  long local_40;
  undefined8 local_38;
  undefined8 local_30;
  ID local_28;
  
  local_38 = param_5;
  local_30 = param_4;
  local_28 = param_3;
  local_40 = _objc_getAssociatedObject(param_3,&_CSToastActivityViewKey);
  if (local_40 == 0) {
    local_50 = objc_stub::sharedStyle((ID)PTR_CSToastManager_00141978);
    IVar1 = _objc_alloc(PTR__OBJC_CLASS___UIView_00141700);
    objc_stub::activitySize(local_50);
    local_80 = param_2;
    objc_stub::activitySize(local_50);
    uVar3 = 0;
    dVar6 = extraout_d0;
    local_90 = param_2;
    local_78 = _CGRectMake(0);
    local_70 = uVar3;
    local_60 = param_2;
    local_58 = UIView::initWithFrame_(IVar1,local_78);
    objc_stub::cs_centerPointForPosition_withToast_(local_28,local_38,local_58);
    uStack_a0 = uVar3;
    objc_stub::setCenter_(local_58,extraout_d0_00);
    IVar1 = objc_stub::backgroundColor(local_50);
    objc_stub::setBackgroundColor_(local_58);
    (*(code *)PTR__objc_release_00124188)(IVar1);
    objc_stub::setAlpha_(local_58,0);
    objc_stub::setAutoresizingMask_(local_58,0x2d);
    objc_stub::cornerRadius(local_50);
    IVar1 = objc_stub::layer(local_58);
    objc_stub::setCornerRadius_(IVar1,extraout_d0_01);
    (*(code *)PTR__objc_release_00124188)(IVar1);
    IVar1 = objc_stub::displayShadow(local_50);
    if ((IVar1 & 1) != 0) {
      IVar1 = objc_stub::shadowColor(local_50);
      _objc_retainAutorelease();
      IVar2 = objc_stub::CGColor(IVar1);
      self_00 = objc_stub::layer(local_58);
      objc_stub::setShadowColor_(self_00,IVar2);
      (*(code *)PTR__objc_release_00124188)(self_00);
      (*(code *)PTR__objc_release_00124188)(IVar1);
      objc_stub::shadowOpacity(local_50);
      IVar1 = objc_stub::layer(local_58);
      objc_stub::setShadowOpacity_(IVar1,(ulong)(uint)(float)extraout_d0_02);
      (*(code *)PTR__objc_release_00124188)(IVar1);
      objc_stub::shadowRadius(local_50);
      IVar1 = objc_stub::layer(local_58);
      objc_stub::setShadowRadius_(IVar1,extraout_d0_03);
      (*(code *)PTR__objc_release_00124188)(IVar1);
      objc_stub::shadowOffset(local_50);
      local_d0 = extraout_d0_04;
      uStack_c8 = uVar3;
      IVar1 = objc_stub::layer(local_58);
      uVar3 = uStack_c8;
      objc_stub::setShadowOffset_(IVar1,local_d0);
      (*(code *)PTR__objc_release_00124188)(IVar1);
    }
    IVar1 = _objc_alloc(PTR__OBJC_CLASS___UIActivityIndicatorView_00141988);
    local_e8 = UIActivityIndicatorView::initWithActivityIndicatorStyle_(IVar1,0);
    objc_stub::bounds(local_58);
    uVar4 = 0x4000000000000000;
    local_110 = uVar3;
    local_100 = param_2;
    objc_stub::bounds(local_58);
    dVar5 = param_2 / 2.0;
    local_130 = uVar4;
    local_120 = param_2;
    local_150 = _CGPointMake(dVar6 / 2.0);
    dStack_148 = dVar5;
    local_f8 = local_150;
    dStack_f0 = dVar5;
    objc_stub::setCenter_(local_e8,local_150,dVar5);
    objc_stub::addSubview_(local_58,local_e8);
    objc_stub::startAnimating(local_e8);
    _objc_setAssociatedObject(local_28,&_CSToastActivityViewKey,local_58,1);
    objc_stub::addSubview_(local_28,local_58);
    self = PTR__OBJC_CLASS___UIView_00141700;
    objc_stub::fadeDuration(local_50);
    local_178 = PTR___NSConcreteStackBlock_00124210;
    local_170 = 0xc2000000;
    local_16c = 0;
    local_168 = ___35__UIView_Toast__makeToastActivity___block_invoke;
    local_160 = &___block_descriptor_40_e8_32s_e5_v8__0l;
    local_158 = (*(code *)PTR__objc_retain_00124190)(local_58);
    UIView::animateWithDuration_delay_options_animations_completion_
              ((ID)self,extraout_d0_05,0,0x20000,&local_178);
  }
  return;
}

