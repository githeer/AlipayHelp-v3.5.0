
/* WARNING: Function: _objc_storeStrong replaced with injection: _objc_store_fixup */
/* WARNING: Function: _objc_retainAutoreleasedReturnValue replaced with injection:
   _objc_retain_fixup */
/* WARNING: Function: _objc_autoreleaseReturnValue replaced with injection: _objc_retain_fixup */
/* WARNING: Restarted to delay deadcode elimination for space: stack */
/* Function Stack Size: 0x20 bytes */

ID AntForestLogPanel::iconWithName_size_(ID param_1,SEL param_2,ID param_3,double param_4)

{
  ID IVar1;
  ID IVar2;
  ID IVar3;
  undefined8 uVar4;
  undefined8 uVar5;
  undefined8 uVar6;
  undefined8 uVar7;
  ID local_28;
  
  IVar1 = _objc_alloc(PTR__OBJC_CLASS___UIImageView_001417a0);
  IVar2 = UIImage::systemImageNamed_((ID)PTR__OBJC_CLASS___UIImage_00141758,param_3);
  IVar1 = UIImageView::initWithImage_(IVar1);
  (*(code *)PTR__objc_release_00124188)(IVar2);
  IVar2 = UIColor::colorWithRed_green_blue_alpha_
                    ((ID)PTR__OBJC_CLASS___UIColor_001416a8,DAT_000ec260,DAT_000ec258,DAT_000ec250,
                     0x3ff0000000000000);
  UIImageView::setTintColor_(IVar1);
  (*(code *)PTR__objc_release_00124188)(IVar2);
  UIImageView::setContentMode_(IVar1,1);
  if (26.0 < param_4) {
    local_28 = (*(code *)PTR__objc_retain_00124190)(IVar1);
  }
  else {
    IVar2 = _objc_alloc(PTR__OBJC_CLASS___UIView_00141700);
    uVar5 = 0;
    uVar7 = 0x403e000000000000;
    uVar6 = 0x403e000000000000;
    uVar4 = _CGRectMake(0);
    IVar2 = UIView::initWithFrame_(IVar2,uVar4,uVar5,uVar6,uVar7);
    IVar3 = UIColor::colorWithRed_green_blue_alpha_
                      ((ID)PTR__OBJC_CLASS___UIColor_001416a8,DAT_000ec268,0x3fee666666666666,
                       DAT_000ec2d0,0x3ff0000000000000);
    UIView::setBackgroundColor_(IVar2);
    (*(code *)PTR__objc_release_00124188)(IVar3);
    IVar3 = UIView::layer(IVar2);
    UIView::setCornerRadius_(IVar3,0x402e000000000000);
    (*(code *)PTR__objc_release_00124188)(IVar3);
    uVar5 = 0x4020000000000000;
    uVar7 = 0x402c000000000000;
    uVar6 = 0x402c000000000000;
    uVar4 = _CGRectMake(0x4020000000000000);
    UIImageView::setFrame_(IVar1,uVar4,uVar5,uVar6,uVar7);
    UIView::addSubview_(IVar2,IVar1);
    IVar1 = UIView::widthAnchor(IVar2);
    IVar3 = UIView::constraintEqualToConstant_(IVar1,0x403e000000000000);
    UIView::setActive_(IVar3,1);
    (*(code *)PTR__objc_release_00124188)(IVar3);
    (*(code *)PTR__objc_release_00124188)(IVar1);
    IVar1 = UIView::heightAnchor(IVar2);
    IVar3 = UIView::constraintEqualToConstant_(IVar1,0x403e000000000000);
    UIView::setActive_(IVar3,1);
    (*(code *)PTR__objc_release_00124188)(IVar3);
    (*(code *)PTR__objc_release_00124188)(IVar1);
    local_28 = (*(code *)PTR__objc_retain_00124190)(IVar2);
  }
  return local_28;
}

