
/* WARNING: Function: _objc_storeStrong replaced with injection: _objc_store_fixup */
/* WARNING: Function: _objc_autoreleaseReturnValue replaced with injection: _objc_retain_fixup */
/* WARNING: Function: _objc_retainAutoreleasedReturnValue replaced with injection:
   _objc_retain_fixup */

undefined8
__UIView_Toast__toastViewForMessage_title_image_style__
          (undefined1 param_1 [16],double param_2,double param_3,double param_4,ID param_5,
          undefined8 param_6,long param_7,long param_8,long param_9,ID param_10)

{
  ID self;
  ID IVar1;
  ID IVar2;
  ID self_00;
  undefined8 extraout_d0;
  double extraout_d0_00;
  undefined8 extraout_d0_01;
  undefined8 extraout_d0_02;
  undefined8 extraout_d0_03;
  double extraout_d0_04;
  undefined8 uVar3;
  double extraout_d0_05;
  double extraout_d0_06;
  double extraout_d0_07;
  double extraout_d0_08;
  double dVar4;
  double extraout_d0_09;
  double extraout_d0_10;
  double extraout_d0_11;
  double extraout_d0_12;
  double extraout_d0_13;
  double extraout_d0_14;
  double extraout_d0_15;
  double extraout_d0_16;
  double extraout_d0_17;
  double extraout_d0_18;
  double extraout_d0_19;
  double dVar5;
  undefined8 uVar6;
  double local_698;
  double local_680;
  double local_668;
  double local_660;
  double local_640;
  double local_630;
  double local_5f8;
  double local_5e8;
  double local_3a0;
  double dStack_398;
  double local_390;
  double dStack_388;
  double local_340;
  double dStack_338;
  double local_330;
  double dStack_328;
  double local_120;
  double local_110;
  double dStack_108;
  ID local_78;
  ID local_70;
  ID local_68;
  ID local_58;
  undefined8 local_28;
  
  if (((param_7 == 0) && (param_8 == 0)) && (param_9 == 0)) {
    local_28 = 0;
  }
  else {
    local_640 = param_4;
    local_58 = param_10;
    if (param_10 == 0) {
      local_58 = objc_stub::sharedStyle((ID)PTR_CSToastManager_00141978);
      (*(code *)PTR__objc_release_00124188)(0);
      local_640 = param_4;
    }
    local_68 = 0;
    local_70 = 0;
    local_78 = 0;
    self = _objc_alloc_init(PTR__OBJC_CLASS___UIView_00141700);
    UIView::setAutoresizingMask_(self,0x2d);
    objc_stub::cornerRadius(local_58);
    IVar1 = UIView::layer(self);
    UIView::setCornerRadius_(IVar1,extraout_d0);
    (*(code *)PTR__objc_release_00124188)(IVar1);
    IVar1 = objc_stub::displayShadow(local_58);
    if ((IVar1 & 1) != 0) {
      IVar1 = objc_stub::shadowColor(local_58);
      _objc_retainAutorelease();
      IVar2 = objc_stub::CGColor(IVar1);
      self_00 = UIView::layer(self);
      UIView::setShadowColor_(self_00,IVar2);
      (*(code *)PTR__objc_release_00124188)(self_00);
      (*(code *)PTR__objc_release_00124188)(IVar1);
      objc_stub::shadowOpacity(local_58);
      IVar1 = UIView::layer(self);
      UIView::setShadowOpacity_(IVar1,(ulong)(uint)(float)extraout_d0_00);
      (*(code *)PTR__objc_release_00124188)(IVar1);
      objc_stub::shadowRadius(local_58);
      IVar1 = UIView::layer(self);
      UIView::setShadowRadius_(IVar1,extraout_d0_01);
      (*(code *)PTR__objc_release_00124188)(IVar1);
      objc_stub::shadowOffset(local_58);
      IVar1 = UIView::layer(self);
      UIView::setShadowOffset_(IVar1,extraout_d0_02);
      (*(code *)PTR__objc_release_00124188)(IVar1);
    }
    IVar1 = objc_stub::backgroundColor(local_58);
    UIView::setBackgroundColor_(self);
    (*(code *)PTR__objc_release_00124188)(IVar1);
    if (param_9 != 0) {
      IVar1 = _objc_alloc(PTR__OBJC_CLASS___UIImageView_001417a0);
      local_78 = UIImageView::initWithImage_(IVar1,param_9);
      (*(code *)PTR__objc_release_00124188)(0);
      UIImageView::setContentMode_(local_78,1);
      objc_stub::horizontalPadding(local_58);
      objc_stub::verticalPadding(local_58);
      objc_stub::imageSize(local_58);
      objc_stub::imageSize(local_58);
      param_3 = extraout_d0_04;
      uVar3 = _CGRectMake(extraout_d0_03);
      UIImageView::setFrame_(local_78,uVar3);
      local_640 = param_2;
    }
    local_120 = *(double *)PTR__CGRectZero_001240a8;
    dStack_108 = *(double *)(PTR__CGRectZero_001240a8 + 0x18);
    local_110 = *(double *)(PTR__CGRectZero_001240a8 + 0x10);
    dVar4 = param_3;
    if (local_78 != 0) {
      objc_stub::horizontalPadding(local_58);
      objc_stub::verticalPadding(local_58);
      UIImageView::bounds(local_78);
      dVar4 = param_3;
      UIImageView::bounds(local_78);
      local_120 = extraout_d0_05;
      local_110 = param_3;
      dStack_108 = local_640;
    }
    if (param_8 != 0) {
      local_70 = _objc_alloc_init(PTR__OBJC_CLASS___UILabel_001416b0);
      (*(code *)PTR__objc_release_00124188)(0);
      IVar1 = objc_stub::titleNumberOfLines(local_58);
      UILabel::setNumberOfLines_(local_70,IVar1);
      IVar1 = objc_stub::titleFont(local_58);
      UILabel::setFont_(local_70);
      (*(code *)PTR__objc_release_00124188)(IVar1);
      IVar1 = objc_stub::titleAlignment(local_58);
      UILabel::setTextAlignment_(local_70,IVar1);
      UILabel::setLineBreakMode_(local_70,4);
      IVar1 = objc_stub::titleColor(local_58);
      UILabel::setTextColor_(local_70);
      (*(code *)PTR__objc_release_00124188)(IVar1);
      IVar1 = UIColor::clearColor((ID)PTR__OBJC_CLASS___UIColor_001416a8);
      UILabel::setBackgroundColor_(local_70);
      (*(code *)PTR__objc_release_00124188)(IVar1);
      UILabel::setAlpha_(local_70,0x3ff0000000000000);
      UILabel::setText_(local_70,param_8);
      objc_stub::bounds(param_5);
      objc_stub::maxWidthPercentage(local_58);
      objc_stub::bounds(param_5);
      objc_stub::maxHeightPercentage(local_58);
      local_640 = local_640 * extraout_d0_07;
      local_5e8 = (double)_CGSizeMake(dVar4 * extraout_d0_06 - local_110);
      local_5f8 = local_640;
      UILabel::sizeThatFits_(local_70,local_5e8);
      if (extraout_d0_08 <= local_5e8) {
        local_5e8 = extraout_d0_08;
      }
      if (local_640 < local_5f8) {
        local_5f8 = local_640;
      }
      dVar4 = (double)_CGSizeMake(local_5e8);
      uVar3 = _CGRectMake(0);
      UILabel::setFrame_(local_70,uVar3);
      local_640 = local_5f8;
    }
    if (param_7 != 0) {
      local_68 = _objc_alloc_init(PTR__OBJC_CLASS___UILabel_001416b0);
      (*(code *)PTR__objc_release_00124188)(0);
      IVar1 = objc_stub::messageNumberOfLines(local_58);
      UILabel::setNumberOfLines_(local_68,IVar1);
      IVar1 = objc_stub::messageFont(local_58);
      UILabel::setFont_(local_68);
      (*(code *)PTR__objc_release_00124188)(IVar1);
      IVar1 = objc_stub::messageAlignment(local_58);
      UILabel::setTextAlignment_(local_68,IVar1);
      UILabel::setLineBreakMode_(local_68,4);
      IVar1 = objc_stub::messageColor(local_58);
      UILabel::setTextColor_(local_68);
      (*(code *)PTR__objc_release_00124188)(IVar1);
      IVar1 = UIColor::clearColor((ID)PTR__OBJC_CLASS___UIColor_001416a8);
      UILabel::setBackgroundColor_(local_68);
      (*(code *)PTR__objc_release_00124188)(IVar1);
      UILabel::setAlpha_(local_68,0x3ff0000000000000);
      UILabel::setText_(local_68,param_7);
      objc_stub::bounds(param_5);
      objc_stub::maxWidthPercentage(local_58);
      objc_stub::bounds(param_5);
      objc_stub::maxHeightPercentage(local_58);
      dVar5 = local_640 * extraout_d0_10;
      local_630 = (double)_CGSizeMake(dVar4 * extraout_d0_09 - local_110);
      local_640 = dVar5;
      UILabel::sizeThatFits_(local_68,local_630);
      if (extraout_d0_11 <= local_630) {
        local_630 = extraout_d0_11;
      }
      if (dVar5 < local_640) {
        local_640 = dVar5;
      }
      dVar4 = (double)_CGSizeMake(local_630);
      uVar6 = 0;
      uVar3 = _CGRectMake(0);
      UILabel::setFrame_(local_68,uVar3,uVar6);
    }
    dStack_338 = *(double *)(PTR__CGRectZero_001240a8 + 8);
    local_340 = *(double *)PTR__CGRectZero_001240a8;
    dStack_328 = *(double *)(PTR__CGRectZero_001240a8 + 0x18);
    dVar5 = dVar4;
    local_330 = *(double *)(PTR__CGRectZero_001240a8 + 0x10);
    if (local_70 != 0) {
      objc_stub::horizontalPadding(local_58);
      local_340 = local_120 + local_110 + extraout_d0_12;
      objc_stub::verticalPadding(local_58);
      UILabel::bounds(local_70);
      dVar5 = dVar4;
      UILabel::bounds(local_70);
      dStack_338 = extraout_d0_13;
      local_330 = dVar4;
      dStack_328 = local_640;
    }
    dStack_398 = *(double *)(PTR__CGRectZero_001240a8 + 8);
    local_3a0 = *(double *)PTR__CGRectZero_001240a8;
    dStack_388 = *(double *)(PTR__CGRectZero_001240a8 + 0x18);
    local_390 = *(double *)(PTR__CGRectZero_001240a8 + 0x10);
    if (local_68 != 0) {
      objc_stub::horizontalPadding(local_58);
      local_3a0 = local_120 + local_110 + extraout_d0_14;
      objc_stub::verticalPadding(local_58);
      dStack_398 = dStack_338 + dStack_328 + extraout_d0_15;
      UILabel::bounds(local_68);
      UILabel::bounds(local_68);
      local_390 = dVar5;
      dStack_388 = local_640;
    }
    if (local_390 <= local_330) {
      local_660 = local_330;
    }
    else {
      local_660 = local_390;
    }
    if (local_3a0 <= local_340) {
      local_668 = local_340;
    }
    else {
      local_668 = local_3a0;
    }
    objc_stub::horizontalPadding(local_58);
    local_680 = local_110 + extraout_d0_16 * 2.0;
    objc_stub::horizontalPadding(local_58);
    dVar4 = local_668 + local_660 + extraout_d0_17;
    if (local_680 < dVar4) {
      local_680 = dVar4;
    }
    objc_stub::verticalPadding(local_58);
    local_698 = dStack_398 + dStack_388 + extraout_d0_18;
    objc_stub::verticalPadding(local_58);
    dStack_108 = dStack_108 + extraout_d0_19 * 2.0;
    if (local_698 < dStack_108) {
      local_698 = dStack_108;
    }
    uVar6 = 0;
    uVar3 = _CGRectMake(0);
    UIView::setFrame_(self,uVar3,uVar6,local_680,local_698);
    if (local_70 != 0) {
      UILabel::setFrame_(local_70,local_340,dStack_338,local_330,dStack_328);
      UIView::addSubview_(self,local_70);
    }
    if (local_68 != 0) {
      UILabel::setFrame_(local_68,local_3a0,dStack_398,local_390,dStack_388);
      UIView::addSubview_(self,local_68);
    }
    if (local_78 != 0) {
      UIView::addSubview_(self,local_78);
    }
    local_28 = (*(code *)PTR__objc_retain_00124190)(self);
  }
  return local_28;
}

