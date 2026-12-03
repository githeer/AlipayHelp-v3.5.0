
/* WARNING: Function: _objc_storeStrong replaced with injection: _objc_store_fixup */
/* WARNING: Function: _objc_retainAutoreleasedReturnValue replaced with injection:
   _objc_retain_fixup */
/* WARNING: Function: _objc_autoreleaseReturnValue replaced with injection: _objc_retain_fixup */
/* Function Stack Size: 0x30 bytes */

ID AntForestSettingsPanel::settingsButtonWithTitle_detail_icon_action_
             (ID param_1,SEL param_2,ID param_3,ID param_4,ID param_5,SEL param_6)

{
  undefined *puVar1;
  ID IVar2;
  ID IVar3;
  ID IVar4;
  ID IVar5;
  ID IVar6;
  ID IVar7;
  ID IVar8;
  ID IVar9;
  ID self;
  ID IVar10;
  ID IVar11;
  ID self_00;
  ID IVar12;
  ID self_01;
  ID IVar13;
  ID self_02;
  ID IVar14;
  ID IVar15;
  ID self_03;
  ID IVar16;
  ID self_04;
  ID IVar17;
  ID IVar18;
  ID self_05;
  ID IVar19;
  ID IVar20;
  ID self_06;
  ID IVar21;
  ID IVar22;
  ID IVar23;
  ID IVar24;
  ID local_1a0;
  ID local_f8;
  ID local_e8;
  ID local_88;
  ID local_80;
  ID local_78;
  ID local_70;
  ID local_68;
  ID local_60;
  ID local_58;
  ID local_50;
  ID local_48;
  ID local_40;
  ID local_38;
  ID local_30;
  long local_28;
  
  local_28 = *(long *)PTR____stack_chk_guard_00124230;
  IVar2 = UIButton::buttonWithType_((ID)PTR__OBJC_CLASS___UIButton_001416e0);
  IVar3 = UIColor::systemBackgroundColor((ID)PTR__OBJC_CLASS___UIColor_001416a8);
  UIButton::setBackgroundColor_(IVar2);
  (*(code *)PTR__objc_release_00124188)(IVar3);
  IVar3 = UIButton::layer(IVar2);
  UIButton::setCornerRadius_(IVar3,0x4030000000000000);
  (*(code *)PTR__objc_release_00124188)(IVar3);
  UIButton::setContentHorizontalAlignment_(IVar2,1);
  UIButton::setTranslatesAutoresizingMaskIntoConstraints_(IVar2,0);
  if (param_6 != (SEL)0x0) {
    UIButton::addTarget_action_forControlEvents_(IVar2,param_1,param_6,0x40);
  }
  IVar3 = _objc_alloc(PTR__OBJC_CLASS___UIImageView_001417a0);
  IVar4 = UIImage::systemImageNamed_((ID)PTR__OBJC_CLASS___UIImage_00141758,param_5);
  IVar3 = UIImageView::initWithImage_(IVar3);
  (*(code *)PTR__objc_release_00124188)(IVar4);
  IVar4 = UIColor::colorWithRed_green_blue_alpha_
                    ((ID)PTR__OBJC_CLASS___UIColor_001416a8,DAT_000ec260,DAT_000ec258,DAT_000ec250,
                     0x3ff0000000000000);
  UIImageView::setTintColor_(IVar3);
  (*(code *)PTR__objc_release_00124188)(IVar4);
  UIImageView::setTranslatesAutoresizingMaskIntoConstraints_(IVar3,0);
  IVar4 = _objc_alloc_init(PTR__OBJC_CLASS___UILabel_001416b0);
  UILabel::setText_(IVar4,param_3);
  IVar5 = UIFont::systemFontOfSize_weight_
                    ((ID)PTR__OBJC_CLASS___UIFont_001416b8,0x4030000000000000,
                     *(undefined8 *)PTR__UIFontWeightSemibold_00124078);
  UILabel::setFont_(IVar4);
  (*(code *)PTR__objc_release_00124188)(IVar5);
  IVar5 = UIColor::labelColor((ID)PTR__OBJC_CLASS___UIColor_001416a8);
  UILabel::setTextColor_(IVar4);
  (*(code *)PTR__objc_release_00124188)(IVar5);
  UILabel::setTranslatesAutoresizingMaskIntoConstraints_(IVar4,0);
  IVar5 = _objc_alloc_init(PTR__OBJC_CLASS___UILabel_001416b0);
  UILabel::setText_(IVar5,param_4);
  IVar6 = UIFont::systemFontOfSize_((ID)PTR__OBJC_CLASS___UIFont_001416b8,0x4026000000000000);
  UILabel::setFont_(IVar5);
  (*(code *)PTR__objc_release_00124188)(IVar6);
  IVar6 = UIColor::secondaryLabelColor((ID)PTR__OBJC_CLASS___UIColor_001416a8);
  UILabel::setTextColor_(IVar5);
  (*(code *)PTR__objc_release_00124188)(IVar6);
  UILabel::setTranslatesAutoresizingMaskIntoConstraints_(IVar5,0);
  UILabel::setTag_(IVar5,0x3ea);
  UILabel::setNumberOfLines_(IVar5,2);
  UILabel::setAdjustsFontSizeToFitWidth_(IVar5,1);
  UILabel::setMinimumScaleFactor_(IVar5,0x3fe8000000000000);
  if (param_6 == (SEL)0x0) {
    local_1a0 = 0;
  }
  else {
    IVar6 = _objc_alloc(PTR__OBJC_CLASS___UIImageView_001417a0);
    local_e8 = UIImage::systemImageNamed_((ID)PTR__OBJC_CLASS___UIImage_00141758,&cf_chevron_right);
    local_1a0 = UIImageView::initWithImage_(IVar6);
    local_f8 = local_1a0;
  }
  IVar6 = (*(code *)PTR__objc_retain_00124190)(local_1a0);
  if (param_6 != (SEL)0x0) {
    (*(code *)PTR__objc_release_00124188)(local_f8);
    (*(code *)PTR__objc_release_00124188)(local_e8);
  }
  IVar7 = UIColor::systemGray3Color((ID)PTR__OBJC_CLASS___UIColor_001416a8);
  objc_stub::setTintColor_(IVar6);
  (*(code *)PTR__objc_release_00124188)(IVar7);
  objc_stub::setTranslatesAutoresizingMaskIntoConstraints_(IVar6,0);
  UIButton::addSubview_(IVar2,IVar3);
  UIButton::addSubview_(IVar2,IVar4);
  UIButton::addSubview_(IVar2,IVar5);
  if (IVar6 != 0) {
    UIButton::addSubview_(IVar2,IVar6);
  }
  puVar1 = PTR__OBJC_CLASS___NSLayoutConstraint_001416f0;
  IVar7 = UIImageView::leadingAnchor(IVar3);
  IVar8 = UIButton::leadingAnchor(IVar2);
  IVar9 = UIImageView::constraintEqualToAnchor_constant_(IVar7,0x4032000000000000);
  local_78 = IVar9;
  self = UIImageView::centerYAnchor(IVar3);
  IVar10 = UIButton::centerYAnchor(IVar2);
  IVar11 = UIImageView::constraintEqualToAnchor_(self);
  local_70 = IVar11;
  self_00 = UIImageView::widthAnchor(IVar3);
  IVar12 = UIImageView::constraintEqualToConstant_(self_00);
  local_68 = IVar12;
  self_01 = UIImageView::heightAnchor(IVar3);
  IVar13 = UIImageView::constraintEqualToConstant_(self_01,0x4036000000000000);
  local_60 = IVar13;
  self_02 = UILabel::topAnchor(IVar4);
  IVar14 = UIButton::topAnchor(IVar2);
  IVar15 = UILabel::constraintEqualToAnchor_constant_(self_02);
  local_58 = IVar15;
  self_03 = UILabel::leadingAnchor(IVar4);
  IVar3 = UIImageView::trailingAnchor(IVar3);
  IVar16 = UILabel::constraintEqualToAnchor_constant_(self_03,0x4028000000000000);
  local_50 = IVar16;
  self_04 = UILabel::trailingAnchor(IVar4);
  IVar17 = UIButton::trailingAnchor(IVar2);
  IVar18 = UILabel::constraintLessThanOrEqualToAnchor_constant_(self_04);
  local_48 = IVar18;
  self_05 = UILabel::topAnchor(IVar5);
  IVar19 = UILabel::bottomAnchor(IVar4);
  IVar20 = UILabel::constraintEqualToAnchor_constant_(self_05,0x4008000000000000);
  local_40 = IVar20;
  self_06 = UILabel::leadingAnchor(IVar5);
  IVar4 = UILabel::leadingAnchor(IVar4);
  IVar21 = UILabel::constraintEqualToAnchor_(self_06);
  local_38 = IVar21;
  IVar5 = UILabel::trailingAnchor(IVar5);
  IVar22 = UIButton::trailingAnchor(IVar2);
  IVar23 = UILabel::constraintLessThanOrEqualToAnchor_constant_(IVar5,0xc053000000000000);
  local_30 = IVar23;
  IVar24 = NSArray::arrayWithObjects_count_((ID)PTR__OBJC_CLASS___NSArray_001416f8,&local_78,10);
  NSLayoutConstraint::activateConstraints_((ID)puVar1);
  (*(code *)PTR__objc_release_00124188)(IVar24);
  (*(code *)PTR__objc_release_00124188)(IVar23);
  (*(code *)PTR__objc_release_00124188)(IVar22);
  (*(code *)PTR__objc_release_00124188)(IVar5);
  (*(code *)PTR__objc_release_00124188)(IVar21);
  (*(code *)PTR__objc_release_00124188)(IVar4);
  (*(code *)PTR__objc_release_00124188)(self_06);
  (*(code *)PTR__objc_release_00124188)(IVar20);
  (*(code *)PTR__objc_release_00124188)(IVar19);
  (*(code *)PTR__objc_release_00124188)(self_05);
  (*(code *)PTR__objc_release_00124188)(IVar18);
  (*(code *)PTR__objc_release_00124188)(IVar17);
  (*(code *)PTR__objc_release_00124188)(self_04);
  (*(code *)PTR__objc_release_00124188)(IVar16);
  (*(code *)PTR__objc_release_00124188)(IVar3);
  (*(code *)PTR__objc_release_00124188)(self_03);
  (*(code *)PTR__objc_release_00124188)(IVar15);
  (*(code *)PTR__objc_release_00124188)(IVar14);
  (*(code *)PTR__objc_release_00124188)(self_02);
  (*(code *)PTR__objc_release_00124188)(IVar13);
  (*(code *)PTR__objc_release_00124188)(self_01);
  (*(code *)PTR__objc_release_00124188)(IVar12);
  (*(code *)PTR__objc_release_00124188)(self_00);
  (*(code *)PTR__objc_release_00124188)(IVar11);
  (*(code *)PTR__objc_release_00124188)(IVar10);
  (*(code *)PTR__objc_release_00124188)(self);
  (*(code *)PTR__objc_release_00124188)(IVar9);
  (*(code *)PTR__objc_release_00124188)(IVar8);
  (*(code *)PTR__objc_release_00124188)(IVar7);
  puVar1 = PTR__OBJC_CLASS___NSLayoutConstraint_001416f0;
  if (IVar6 != 0) {
    IVar3 = objc_stub::trailingAnchor(IVar6);
    IVar4 = UIButton::trailingAnchor(IVar2);
    IVar5 = objc_stub::constraintEqualToAnchor_constant_(IVar3,0xc032000000000000);
    local_88 = IVar5;
    IVar6 = objc_stub::centerYAnchor(IVar6);
    IVar7 = UIButton::centerYAnchor(IVar2);
    IVar8 = objc_stub::constraintEqualToAnchor_(IVar6);
    local_80 = IVar8;
    IVar9 = NSArray::arrayWithObjects_count_((ID)PTR__OBJC_CLASS___NSArray_001416f8,&local_88,2);
    NSLayoutConstraint::activateConstraints_((ID)puVar1);
    (*(code *)PTR__objc_release_00124188)(IVar9);
    (*(code *)PTR__objc_release_00124188)(IVar8);
    (*(code *)PTR__objc_release_00124188)(IVar7);
    (*(code *)PTR__objc_release_00124188)(IVar6);
    (*(code *)PTR__objc_release_00124188)(IVar5);
    (*(code *)PTR__objc_release_00124188)(IVar4);
    (*(code *)PTR__objc_release_00124188)(IVar3);
  }
  IVar2 = (*(code *)PTR__objc_retain_00124190)(IVar2);
  if (*(long *)PTR____stack_chk_guard_00124230 - local_28 != 0) {
                    /* WARNING: Subroutine does not return */
    ___stack_chk_fail(*(long *)PTR____stack_chk_guard_00124230 - local_28);
  }
  return IVar2;
}

