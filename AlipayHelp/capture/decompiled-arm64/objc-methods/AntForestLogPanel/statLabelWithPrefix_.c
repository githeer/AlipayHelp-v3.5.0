
/* WARNING: Function: _objc_storeStrong replaced with injection: _objc_store_fixup */
/* WARNING: Function: _objc_retainAutoreleasedReturnValue replaced with injection:
   _objc_retain_fixup */
/* WARNING: Function: _objc_autoreleaseReturnValue replaced with injection: _objc_retain_fixup */
/* Function Stack Size: 0x18 bytes */

ID AntForestLogPanel::statLabelWithPrefix_(ID param_1,SEL param_2,ID param_3)

{
  ID IVar1;
  ID IVar2;
  
  IVar1 = _objc_alloc_init(PTR__OBJC_CLASS___UILabel_001416b0);
  UILabel::setNumberOfLines_(IVar1,2);
  IVar2 = UIFont::monospacedDigitSystemFontOfSize_weight_
                    ((ID)PTR__OBJC_CLASS___UIFont_001416b8,0x4032000000000000,
                     *(undefined8 *)PTR__UIFontWeightBold_00124060);
  UILabel::setFont_(IVar1);
  (*(code *)PTR__objc_release_00124188)(IVar2);
  UILabel::setAdjustsFontSizeToFitWidth_(IVar1,1);
  UILabel::setMinimumScaleFactor_(IVar1,DAT_000ec2e0);
  IVar2 = UIColor::colorWithRed_green_blue_alpha_
                    ((ID)PTR__OBJC_CLASS___UIColor_001416a8,DAT_000ec2b0,DAT_000ec2a8,DAT_000ec2a0,
                     0x3ff0000000000000);
  UILabel::setTextColor_(IVar1);
  (*(code *)PTR__objc_release_00124188)(IVar2);
  IVar1 = (*(code *)PTR__objc_retain_00124190)(IVar1);
  return IVar1;
}

