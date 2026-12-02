
/* WARNING: Function: _objc_retainAutoreleasedReturnValue replaced with injection:
   _objc_retain_fixup */
/* WARNING: Function: _objc_storeStrong replaced with injection: _objc_store_fixup */
/* WARNING: Function: _objc_autoreleaseReturnValue replaced with injection: _objc_retain_fixup */
/* Function Stack Size: 0x10 bytes */

ID AntForestHomePanel::statValueLabel(ID param_1,SEL param_2)

{
  ID IVar1;
  ID IVar2;
  
  IVar1 = _objc_alloc_init(PTR__OBJC_CLASS___UILabel_001416b0);
  IVar2 = UIFont::systemFontOfSize_weight_
                    ((ID)PTR__OBJC_CLASS___UIFont_001416b8,0x403a000000000000,
                     *(undefined8 *)PTR__UIFontWeightBold_00124060);
  UILabel::setFont_(IVar1);
  (*(code *)PTR__objc_release_00124188)(IVar2);
  IVar2 = UIColor::whiteColor((ID)PTR__OBJC_CLASS___UIColor_001416a8);
  UILabel::setTextColor_(IVar1);
  (*(code *)PTR__objc_release_00124188)(IVar2);
  UILabel::setTranslatesAutoresizingMaskIntoConstraints_(IVar1,0);
  IVar1 = (*(code *)PTR__objc_retain_00124190)(IVar1);
  return IVar1;
}

