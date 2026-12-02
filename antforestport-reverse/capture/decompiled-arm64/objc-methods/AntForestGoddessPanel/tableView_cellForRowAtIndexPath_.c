
/* WARNING: Function: _objc_storeStrong replaced with injection: _objc_store_fixup */
/* WARNING: Function: _objc_retainAutoreleasedReturnValue replaced with injection:
   _objc_retain_fixup */
/* WARNING: Function: _objc_autoreleaseReturnValue replaced with injection: _objc_retain_fixup */
/* Function Stack Size: 0x20 bytes */

ID AntForestGoddessPanel::tableView_cellForRowAtIndexPath_
             (ID param_1,SEL param_2,ID param_3,ID param_4)

{
  long lVar1;
  undefined *self;
  ID IVar2;
  ID IVar3;
  ID IVar4;
  ID self_00;
  ID IVar5;
  ID IVar6;
  ID self_01;
  ID self_02;
  ID IVar7;
  ID IVar8;
  ID self_03;
  ID self_04;
  ID IVar9;
  ID IVar10;
  ID self_05;
  ID IVar11;
  ID IVar12;
  ID self_06;
  ID IVar13;
  ID IVar14;
  ID self_07;
  ID IVar15;
  ID self_08;
  ID IVar16;
  ID IVar17;
  ID IVar18;
  ID local_280;
  cfstringStruct *local_260;
  ID local_118;
  ID local_d8;
  cfstringStruct *local_c8;
  ID local_98;
  ID local_88;
  ID local_60;
  ID local_58;
  ID local_50;
  ID local_48;
  ID local_40;
  ID local_38;
  ID local_30;
  long local_28;
  
  local_28 = *(long *)PTR____stack_chk_guard_00124230;
  local_88 = objc_stub::dequeueReusableCellWithIdentifier_
                       (param_3,_tableView_cellForRowAtIndexPath__cid_1544);
  if (local_88 == 0) {
    IVar2 = _objc_alloc(PTR__OBJC_CLASS___UITableViewCell_00141738);
    local_88 = UITableViewCell::initWithStyle_reuseIdentifier_
                         (IVar2,0,_tableView_cellForRowAtIndexPath__cid_1544);
    (*(code *)PTR__objc_release_00124188)(0);
    UITableViewCell::setSelectionStyle_(local_88,0);
    IVar2 = UIColor::clearColor((ID)PTR__OBJC_CLASS___UIColor_001416a8);
    UITableViewCell::setBackgroundColor_(local_88);
    (*(code *)PTR__objc_release_00124188)(IVar2);
    IVar2 = _objc_alloc_init(PTR__OBJC_CLASS___UILabel_001416b0);
    UILabel::setTag_(IVar2,0x3e9);
    IVar3 = UIFont::fontWithName_size_
                      ((ID)PTR__OBJC_CLASS___UIFont_001416b8,0x4024000000000000,&cf_Menlo);
    if (IVar3 == 0) {
      local_118 = UIFont::systemFontOfSize_
                            ((ID)PTR__OBJC_CLASS___UIFont_001416b8,0x4024000000000000);
      local_98 = local_118;
    }
    else {
      local_118 = IVar3;
    }
    UILabel::setFont_(IVar2,local_118);
    if (IVar3 == 0) {
      (*(code *)PTR__objc_release_00124188)(local_98);
    }
    (*(code *)PTR__objc_release_00124188)(IVar3);
    IVar3 = UIColor::colorWithWhite_alpha_((ID)PTR__OBJC_CLASS___UIColor_001416a8,DAT_000ec310);
    UILabel::setTextColor_(IVar2);
    (*(code *)PTR__objc_release_00124188)(IVar3);
    UILabel::setTranslatesAutoresizingMaskIntoConstraints_(IVar2,0);
    IVar3 = UITableViewCell::contentView(local_88);
    UITableViewCell::addSubview_(IVar3,IVar2);
    (*(code *)PTR__objc_release_00124188)(IVar3);
    IVar3 = _objc_alloc_init(PTR__OBJC_CLASS___UILabel_001416b0);
    UILabel::setTag_(IVar3,0x3ea);
    IVar4 = UIFont::systemFontOfSize_((ID)PTR__OBJC_CLASS___UIFont_001416b8,0x402a000000000000);
    UILabel::setFont_(IVar3);
    (*(code *)PTR__objc_release_00124188)(IVar4);
    IVar4 = UIColor::colorWithWhite_alpha_
                      ((ID)PTR__OBJC_CLASS___UIColor_001416a8,DAT_000ec398,0x3ff0000000000000);
    UILabel::setTextColor_(IVar3);
    (*(code *)PTR__objc_release_00124188)(IVar4);
    UILabel::setNumberOfLines_(IVar3,3);
    UILabel::setTranslatesAutoresizingMaskIntoConstraints_(IVar3,0);
    IVar4 = UITableViewCell::contentView(local_88);
    UITableViewCell::addSubview_(IVar4,IVar3);
    (*(code *)PTR__objc_release_00124188)(IVar4);
    self = PTR__OBJC_CLASS___NSLayoutConstraint_001416f0;
    IVar4 = UILabel::leadingAnchor(IVar2);
    self_00 = UITableViewCell::contentView(local_88);
    IVar5 = UITableViewCell::leadingAnchor(self_00);
    IVar6 = UILabel::constraintEqualToAnchor_constant_(IVar4,0x4010000000000000);
    local_60 = IVar6;
    self_01 = UILabel::topAnchor(IVar2);
    self_02 = UITableViewCell::contentView(local_88);
    IVar7 = UITableViewCell::topAnchor(self_02);
    IVar8 = UILabel::constraintEqualToAnchor_constant_(self_01,0x4020000000000000);
    local_58 = IVar8;
    self_03 = UILabel::trailingAnchor(IVar2);
    self_04 = UITableViewCell::contentView(local_88);
    IVar9 = UITableViewCell::trailingAnchor(self_04);
    IVar10 = UILabel::constraintEqualToAnchor_constant_(self_03,0xc010000000000000);
    local_50 = IVar10;
    self_05 = UILabel::leadingAnchor(IVar3);
    IVar11 = UILabel::leadingAnchor(IVar2);
    IVar12 = UILabel::constraintEqualToAnchor_(self_05);
    local_48 = IVar12;
    self_06 = UILabel::trailingAnchor(IVar3);
    IVar13 = UILabel::trailingAnchor(IVar2);
    IVar14 = UILabel::constraintEqualToAnchor_(self_06);
    local_40 = IVar14;
    self_07 = UILabel::topAnchor(IVar3);
    IVar2 = UILabel::bottomAnchor(IVar2);
    IVar15 = UILabel::constraintEqualToAnchor_constant_(self_07,0x4000000000000000);
    local_38 = IVar15;
    IVar3 = UILabel::bottomAnchor(IVar3);
    self_08 = UITableViewCell::contentView(local_88);
    IVar16 = UITableViewCell::bottomAnchor(self_08);
    IVar17 = UILabel::constraintEqualToAnchor_constant_(IVar3,0xc020000000000000);
    local_30 = IVar17;
    IVar18 = NSArray::arrayWithObjects_count_((ID)PTR__OBJC_CLASS___NSArray_001416f8,&local_60,7);
    NSLayoutConstraint::activateConstraints_((ID)self);
    (*(code *)PTR__objc_release_00124188)(IVar18);
    (*(code *)PTR__objc_release_00124188)(IVar17);
    (*(code *)PTR__objc_release_00124188)(IVar16);
    (*(code *)PTR__objc_release_00124188)(self_08);
    (*(code *)PTR__objc_release_00124188)(IVar3);
    (*(code *)PTR__objc_release_00124188)(IVar15);
    (*(code *)PTR__objc_release_00124188)(IVar2);
    (*(code *)PTR__objc_release_00124188)(self_07);
    (*(code *)PTR__objc_release_00124188)(IVar14);
    (*(code *)PTR__objc_release_00124188)(IVar13);
    (*(code *)PTR__objc_release_00124188)(self_06);
    (*(code *)PTR__objc_release_00124188)(IVar12);
    (*(code *)PTR__objc_release_00124188)(IVar11);
    (*(code *)PTR__objc_release_00124188)(self_05);
    (*(code *)PTR__objc_release_00124188)(IVar10);
    (*(code *)PTR__objc_release_00124188)(IVar9);
    (*(code *)PTR__objc_release_00124188)(self_04);
    (*(code *)PTR__objc_release_00124188)(self_03);
    (*(code *)PTR__objc_release_00124188)(IVar8);
    (*(code *)PTR__objc_release_00124188)(IVar7);
    (*(code *)PTR__objc_release_00124188)(self_02);
    (*(code *)PTR__objc_release_00124188)(self_01);
    (*(code *)PTR__objc_release_00124188)(IVar6);
    (*(code *)PTR__objc_release_00124188)(IVar5);
    (*(code *)PTR__objc_release_00124188)(self_00);
    (*(code *)PTR__objc_release_00124188)(IVar4);
  }
  IVar2 = logs(param_1);
  IVar3 = objc_stub::row(param_4);
  local_280 = objc_stub::objectAtIndexedSubscript_(IVar2,IVar3);
  (*(code *)PTR__objc_release_00124188)(IVar2);
  IVar2 = objc_stub::rangeOfString_(local_280,&cf_newline_s_);
  lVar1 = IVar2 + 0x8000000000000001;
  if (lVar1 == 0) {
    local_260 = &cf___;
  }
  else {
    local_260 = (cfstringStruct *)objc_stub::substringToIndex_(local_280,lVar1,IVar2);
    local_c8 = local_260;
  }
  IVar3 = UITableViewCell::contentView(local_88);
  IVar4 = UITableViewCell::viewWithTag_(IVar3,0x3e9);
  UITableViewCell::setText_(IVar4,local_260);
  (*(code *)PTR__objc_release_00124188)(IVar4);
  (*(code *)PTR__objc_release_00124188)(IVar3);
  if (lVar1 != 0) {
    (*(code *)PTR__objc_release_00124188)(local_c8);
  }
  if (IVar2 != 0x7fffffffffffffff) {
    local_280 = objc_stub::substringFromIndex_(local_280,IVar2 + 1);
    local_d8 = local_280;
  }
  IVar3 = UITableViewCell::contentView(local_88);
  IVar4 = UITableViewCell::viewWithTag_(IVar3,0x3ea);
  UITableViewCell::setText_(IVar4,local_280);
  (*(code *)PTR__objc_release_00124188)(IVar4);
  (*(code *)PTR__objc_release_00124188)(IVar3);
  if (IVar2 != 0x7fffffffffffffff) {
    (*(code *)PTR__objc_release_00124188)(local_d8);
  }
  IVar2 = (*(code *)PTR__objc_retain_00124190)(local_88);
  if (*(long *)PTR____stack_chk_guard_00124230 - local_28 != 0) {
                    /* WARNING: Subroutine does not return */
    ___stack_chk_fail(*(long *)PTR____stack_chk_guard_00124230 - local_28);
  }
  return IVar2;
}

