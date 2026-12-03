
/* WARNING: Function: _objc_storeStrong replaced with injection: _objc_store_fixup */
/* WARNING: Function: _objc_retainAutoreleasedReturnValue replaced with injection:
   _objc_retain_fixup */
/* WARNING: Function: _objc_autoreleaseReturnValue replaced with injection: _objc_retain_fixup */
/* Function Stack Size: 0x20 bytes */

ID AntForestLogPanel::tableView_cellForRowAtIndexPath_(ID param_1,SEL param_2,ID param_3,ID param_4)

{
  undefined *self;
  ID IVar1;
  ID IVar2;
  ID IVar3;
  ID IVar4;
  ID IVar5;
  ID self_00;
  ID self_01;
  ID IVar6;
  ID IVar7;
  ID self_02;
  ID IVar8;
  ID self_03;
  ID IVar9;
  ID self_04;
  ID IVar10;
  ID self_05;
  ID self_06;
  ID IVar11;
  ID IVar12;
  ID self_07;
  ID self_08;
  ID IVar13;
  ID IVar14;
  ID self_09;
  ID self_10;
  ID IVar15;
  ID IVar16;
  ID IVar17;
  ID local_a0;
  ID local_90;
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
  local_90 = objc_stub::dequeueReusableCellWithIdentifier_
                       (param_3,_tableView_cellForRowAtIndexPath__identifier);
  if (local_90 == 0) {
    IVar1 = _objc_alloc(PTR__OBJC_CLASS___UITableViewCell_00141738);
    local_90 = UITableViewCell::initWithStyle_reuseIdentifier_
                         (IVar1,0,_tableView_cellForRowAtIndexPath__identifier);
    (*(code *)PTR__objc_release_00124188)(0);
    UITableViewCell::setSelectionStyle_(local_90,0);
    IVar1 = _objc_alloc(PTR__OBJC_CLASS___UIImageView_001417a0);
    IVar2 = UIImage::systemImageNamed_
                      ((ID)PTR__OBJC_CLASS___UIImage_00141758,&cf_checkmark_circle_fill);
    IVar1 = UIImageView::initWithImage_(IVar1);
    (*(code *)PTR__objc_release_00124188)(0);
    (*(code *)PTR__objc_release_00124188)(IVar2);
    UIImageView::setTag_(IVar1,1);
    IVar2 = UIColor::colorWithRed_green_blue_alpha_
                      ((ID)PTR__OBJC_CLASS___UIColor_001416a8,DAT_000ec260,DAT_000ec258,DAT_000ec250
                       ,0x3ff0000000000000);
    UIImageView::setTintColor_(IVar1);
    (*(code *)PTR__objc_release_00124188)(IVar2);
    UIImageView::setTranslatesAutoresizingMaskIntoConstraints_(IVar1,0);
    local_a0 = _objc_alloc_init(PTR__OBJC_CLASS___UILabel_001416b0);
    (*(code *)PTR__objc_release_00124188)(0);
    UILabel::setTag_(local_a0,2);
    IVar2 = UIFont::systemFontOfSize_((ID)PTR__OBJC_CLASS___UIFont_001416b8,0x402c000000000000);
    UILabel::setFont_(local_a0);
    (*(code *)PTR__objc_release_00124188)(IVar2);
    UILabel::setNumberOfLines_(local_a0,0);
    UILabel::setLineBreakMode_(local_a0,0);
    UILabel::setTranslatesAutoresizingMaskIntoConstraints_(local_a0,0);
    IVar2 = UITableViewCell::contentView(local_90);
    UITableViewCell::addSubview_(IVar2,IVar1);
    (*(code *)PTR__objc_release_00124188)(IVar2);
    IVar2 = UITableViewCell::contentView(local_90);
    UITableViewCell::addSubview_(IVar2,local_a0);
    (*(code *)PTR__objc_release_00124188)(IVar2);
    self = PTR__OBJC_CLASS___NSLayoutConstraint_001416f0;
    IVar2 = UIImageView::leadingAnchor(IVar1);
    IVar3 = UITableViewCell::contentView(local_90);
    IVar4 = UITableViewCell::leadingAnchor(IVar3);
    IVar5 = UIImageView::constraintEqualToAnchor_constant_(IVar2,0x4034000000000000);
    local_68 = IVar5;
    self_00 = UIImageView::centerYAnchor(IVar1);
    self_01 = UITableViewCell::contentView(local_90);
    IVar6 = UITableViewCell::centerYAnchor(self_01);
    IVar7 = UIImageView::constraintEqualToAnchor_(self_00);
    local_60 = IVar7;
    self_02 = UIImageView::widthAnchor(IVar1);
    IVar8 = UIImageView::constraintEqualToConstant_(self_02);
    local_58 = IVar8;
    self_03 = UIImageView::heightAnchor(IVar1);
    IVar9 = UIImageView::constraintEqualToConstant_(self_03,0x4038000000000000);
    local_50 = IVar9;
    self_04 = UILabel::leadingAnchor(local_a0);
    IVar1 = UIImageView::trailingAnchor(IVar1);
    IVar10 = UILabel::constraintEqualToAnchor_constant_(self_04,0x4028000000000000);
    local_48 = IVar10;
    self_05 = UILabel::topAnchor(local_a0);
    self_06 = UITableViewCell::contentView(local_90);
    IVar11 = UITableViewCell::topAnchor(self_06);
    IVar12 = UILabel::constraintEqualToAnchor_constant_(self_05,0x4020000000000000);
    local_40 = IVar12;
    self_07 = UILabel::trailingAnchor(local_a0);
    self_08 = UITableViewCell::contentView(local_90);
    IVar13 = UITableViewCell::trailingAnchor(self_08);
    IVar14 = UILabel::constraintEqualToAnchor_constant_(self_07,0xc034000000000000);
    local_38 = IVar14;
    self_09 = UILabel::bottomAnchor(local_a0);
    self_10 = UITableViewCell::contentView(local_90);
    IVar15 = UITableViewCell::bottomAnchor(self_10);
    IVar16 = UILabel::constraintEqualToAnchor_constant_(self_09,0xc020000000000000);
    local_30 = IVar16;
    IVar17 = NSArray::arrayWithObjects_count_((ID)PTR__OBJC_CLASS___NSArray_001416f8,&local_68,8);
    NSLayoutConstraint::activateConstraints_((ID)self);
    (*(code *)PTR__objc_release_00124188)(IVar17);
    (*(code *)PTR__objc_release_00124188)(IVar16);
    (*(code *)PTR__objc_release_00124188)(IVar15);
    (*(code *)PTR__objc_release_00124188)(self_10);
    (*(code *)PTR__objc_release_00124188)(self_09);
    (*(code *)PTR__objc_release_00124188)(IVar14);
    (*(code *)PTR__objc_release_00124188)(IVar13);
    (*(code *)PTR__objc_release_00124188)(self_08);
    (*(code *)PTR__objc_release_00124188)(self_07);
    (*(code *)PTR__objc_release_00124188)(IVar12);
    (*(code *)PTR__objc_release_00124188)(IVar11);
    (*(code *)PTR__objc_release_00124188)(self_06);
    (*(code *)PTR__objc_release_00124188)(self_05);
    (*(code *)PTR__objc_release_00124188)(IVar10);
    (*(code *)PTR__objc_release_00124188)(IVar1);
    (*(code *)PTR__objc_release_00124188)(self_04);
    (*(code *)PTR__objc_release_00124188)(IVar9);
    (*(code *)PTR__objc_release_00124188)(self_03);
    (*(code *)PTR__objc_release_00124188)(IVar8);
    (*(code *)PTR__objc_release_00124188)(self_02);
    (*(code *)PTR__objc_release_00124188)(IVar7);
    (*(code *)PTR__objc_release_00124188)(IVar6);
    (*(code *)PTR__objc_release_00124188)(self_01);
    (*(code *)PTR__objc_release_00124188)(self_00);
    (*(code *)PTR__objc_release_00124188)(IVar5);
    (*(code *)PTR__objc_release_00124188)(IVar4);
    (*(code *)PTR__objc_release_00124188)(IVar3);
    (*(code *)PTR__objc_release_00124188)(IVar2);
  }
  else {
    IVar1 = objc_stub::contentView(local_90);
    objc_stub::viewWithTag_(IVar1,1);
    (*(code *)PTR__objc_release_00124188)(0);
    (*(code *)PTR__objc_release_00124188)(IVar1);
    IVar1 = objc_stub::contentView(local_90);
    local_a0 = objc_stub::viewWithTag_(IVar1,2);
    (*(code *)PTR__objc_release_00124188)(0);
    (*(code *)PTR__objc_release_00124188)(IVar1);
  }
  IVar1 = AntForestManager::sharedInstance((ID)PTR_AntForestManager_001416e8);
  IVar2 = AntForestManager::logRecord(IVar1);
  (*(code *)PTR__objc_release_00124188)(IVar1);
  IVar1 = objc_stub::count(IVar2);
  IVar3 = objc_stub::row(param_4);
  IVar1 = objc_stub::objectAtIndexedSubscript_(IVar2,(IVar1 - IVar3) + -1);
  objc_stub::setText_(local_a0);
  (*(code *)PTR__objc_release_00124188)(IVar1);
  IVar1 = UIColor::clearColor((ID)PTR__OBJC_CLASS___UIColor_001416a8);
  objc_stub::setBackgroundColor_(local_90);
  (*(code *)PTR__objc_release_00124188)(IVar1);
  IVar1 = (*(code *)PTR__objc_retain_00124190)(local_90);
  if (*(long *)PTR____stack_chk_guard_00124230 - local_28 != 0) {
                    /* WARNING: Subroutine does not return */
    ___stack_chk_fail(*(long *)PTR____stack_chk_guard_00124230 - local_28);
  }
  return IVar1;
}

