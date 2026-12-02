
/* WARNING: Function: _objc_storeStrong replaced with injection: _objc_store_fixup */
/* WARNING: Function: _objc_retainAutoreleasedReturnValue replaced with injection:
   _objc_retain_fixup */
/* WARNING: Function: _objc_autoreleaseReturnValue replaced with injection: _objc_retain_fixup */
/* Function Stack Size: 0x20 bytes */

ID AntForestStepSimulatorPanel::numberFieldWithText_placeholder_
             (ID param_1,SEL param_2,ID param_3,ID param_4)

{
  ID IVar1;
  ID IVar2;
  
  IVar1 = _objc_alloc_init(PTR__OBJC_CLASS___UITextField_001417c8);
  UITextField::setText_(IVar1,param_3);
  UITextField::setPlaceholder_(IVar1,param_4);
  UITextField::setKeyboardType_(IVar1,4);
  UITextField::setTextAlignment_(IVar1,1);
  UITextField::setBorderStyle_(IVar1,3);
  IVar2 = UIFont::monospacedDigitSystemFontOfSize_weight_
                    ((ID)PTR__OBJC_CLASS___UIFont_001416b8,0x4030000000000000,
                     *(undefined8 *)PTR__UIFontWeightMedium_00124068);
  UITextField::setFont_(IVar1);
  (*(code *)PTR__objc_release_00124188)(IVar2);
  UITextField::setTranslatesAutoresizingMaskIntoConstraints_(IVar1,0);
  IVar1 = (*(code *)PTR__objc_retain_00124190)(IVar1);
  return IVar1;
}

