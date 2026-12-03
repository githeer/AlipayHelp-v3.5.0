
/* WARNING: Function: _objc_storeStrong replaced with injection: _objc_store_fixup */
/* WARNING: Function: _objc_retainAutoreleasedReturnValue replaced with injection:
   _objc_retain_fixup */
/* Function Stack Size: 0x10 bytes */

ID CSToastStyle::initWithDefaultStyle(ID param_1,SEL param_2)

{
  ID IVar1;
  ID IVar2;
  undefined8 uVar3;
  undefined8 uVar4;
  ID local_40;
  undefined *local_38;
  SEL local_30;
  ID local_28;
  
  uVar3 = DAT_000ec278;
  local_28 = 0;
  local_38 = PTR_CSToastStyle_00141a00;
  local_40 = param_1;
  local_30 = param_2;
  local_28 = NSObject::init((ID)&local_40,PTR_s_init_00141678);
  if (local_28 != 0) {
    IVar1 = UIColor::blackColor((ID)PTR__OBJC_CLASS___UIColor_001416a8);
    IVar2 = UIColor::colorWithAlphaComponent_(IVar1,uVar3);
    objc_stub::setBackgroundColor_(local_28);
    (*(code *)PTR__objc_release_00124188)(IVar2);
    (*(code *)PTR__objc_release_00124188)(IVar1);
    IVar1 = UIColor::whiteColor((ID)PTR__OBJC_CLASS___UIColor_001416a8);
    objc_stub::setTitleColor_(local_28);
    (*(code *)PTR__objc_release_00124188)(IVar1);
    IVar1 = UIColor::whiteColor((ID)PTR__OBJC_CLASS___UIColor_001416a8);
    objc_stub::setMessageColor_(local_28);
    (*(code *)PTR__objc_release_00124188)(IVar1);
    objc_stub::setMaxWidthPercentage_(local_28,uVar3);
    objc_stub::setMaxHeightPercentage_(local_28,uVar3);
    objc_stub::setHorizontalPadding_(local_28);
    objc_stub::setVerticalPadding_(local_28,0x4024000000000000);
    objc_stub::setCornerRadius_(local_28,0x4024000000000000);
    IVar1 = UIFont::boldSystemFontOfSize_((ID)PTR__OBJC_CLASS___UIFont_001416b8);
    objc_stub::setTitleFont_(local_28);
    (*(code *)PTR__objc_release_00124188)(IVar1);
    IVar1 = UIFont::systemFontOfSize_((ID)PTR__OBJC_CLASS___UIFont_001416b8,0x4030000000000000);
    objc_stub::setMessageFont_(local_28);
    (*(code *)PTR__objc_release_00124188)(IVar1);
    objc_stub::setTitleAlignment_(local_28);
    objc_stub::setMessageAlignment_(local_28,0);
    objc_stub::setTitleNumberOfLines_(local_28,0);
    objc_stub::setMessageNumberOfLines_(local_28,0);
    objc_stub::setDisplayShadow_(local_28,0);
    objc_stub::setShadowOpacity_(local_28,uVar3);
    objc_stub::setShadowRadius_(local_28,0x4018000000000000);
    uVar4 = 0x4010000000000000;
    uVar3 = _CGSizeMake(0x4010000000000000);
    objc_stub::setShadowOffset_(local_28,uVar3,uVar4);
    uVar4 = 0x4054000000000000;
    uVar3 = _CGSizeMake(0x4054000000000000);
    objc_stub::setImageSize_(local_28,uVar3,uVar4);
    uVar4 = 0x4059000000000000;
    uVar3 = _CGSizeMake(0x4059000000000000);
    objc_stub::setActivitySize_(local_28,uVar3,uVar4);
    objc_stub::setFadeDuration_(local_28,DAT_000ec350);
  }
  IVar1 = (*(code *)PTR__objc_retain_00124190)(local_28);
  return IVar1;
}

