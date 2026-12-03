
/* WARNING: Function: _objc_storeStrong replaced with injection: _objc_store_fixup */
/* WARNING: Function: _objc_retainAutoreleasedReturnValue replaced with injection:
   _objc_retain_fixup */
/* WARNING: Function: _objc_autoreleaseReturnValue replaced with injection: _objc_retain_fixup */
/* Function Stack Size: 0x28 bytes */

ID AntForestLogPanel::topBarButtonWithIcon_action_accessibilityLabel_
             (ID param_1,SEL param_2,ID param_3,SEL param_4,ID param_5)

{
  undefined8 uVar1;
  undefined8 uVar2;
  undefined8 uVar3;
  ID IVar4;
  ID IVar5;
  ID IVar6;
  
  uVar3 = DAT_000ec260;
  uVar2 = DAT_000ec258;
  uVar1 = DAT_000ec250;
  IVar4 = UIButton::buttonWithType_((ID)PTR__OBJC_CLASS___UIButton_001416e0,1);
  IVar5 = UIImageSymbolConfiguration::configurationWithPointSize_weight_
                    ((ID)PTR__OBJC_CLASS___UIImageSymbolConfiguration_00141760,0x402c000000000000,6)
  ;
  IVar5 = UIImage::systemImageNamed_withConfiguration_
                    ((ID)PTR__OBJC_CLASS___UIImage_00141758,param_3,IVar5);
  UIButton::setImage_forState_(IVar4,IVar5,0);
  IVar5 = UIColor::colorWithRed_green_blue_alpha_
                    ((ID)PTR__OBJC_CLASS___UIColor_001416a8,uVar3,uVar2,uVar1,0x3ff0000000000000);
  UIButton::setTintColor_(IVar4);
  (*(code *)PTR__objc_release_00124188)(IVar5);
  IVar5 = UIColor::colorWithRed_green_blue_alpha_
                    ((ID)PTR__OBJC_CLASS___UIColor_001416a8,uVar3,uVar2,uVar1,DAT_000ec2d8);
  UIButton::setBackgroundColor_(IVar4);
  (*(code *)PTR__objc_release_00124188)(IVar5);
  IVar5 = UIButton::layer(IVar4);
  UIButton::setCornerRadius_(IVar5,0x4031000000000000);
  (*(code *)PTR__objc_release_00124188)(IVar5);
  IVar5 = UIButton::layer(IVar4);
  UIButton::setMasksToBounds_(IVar5,1);
  (*(code *)PTR__objc_release_00124188)(IVar5);
  UIButton::setAccessibilityLabel_(IVar4,param_5);
  if (param_4 != (SEL)0x0) {
    UIButton::addTarget_action_forControlEvents_(IVar4,param_1,param_4,0x40);
  }
  UIButton::setTranslatesAutoresizingMaskIntoConstraints_(IVar4,0);
  IVar5 = UIButton::widthAnchor(IVar4);
  IVar6 = UIButton::constraintEqualToConstant_(IVar5);
  UIButton::setActive_(IVar6,1);
  (*(code *)PTR__objc_release_00124188)(IVar6);
  (*(code *)PTR__objc_release_00124188)(IVar5);
  IVar5 = UIButton::heightAnchor(IVar4);
  IVar6 = UIButton::constraintEqualToConstant_(IVar5,0x4041000000000000);
  UIButton::setActive_(IVar6,1);
  (*(code *)PTR__objc_release_00124188)(IVar6);
  (*(code *)PTR__objc_release_00124188)(IVar5);
  IVar4 = (*(code *)PTR__objc_retain_00124190)(IVar4);
  return IVar4;
}

