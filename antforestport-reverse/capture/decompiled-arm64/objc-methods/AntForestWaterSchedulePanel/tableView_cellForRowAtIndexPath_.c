
/* WARNING: Function: _objc_storeStrong replaced with injection: _objc_store_fixup */
/* WARNING: Function: _objc_retainAutoreleasedReturnValue replaced with injection:
   _objc_retain_fixup */
/* WARNING: Function: _objc_autoreleaseReturnValue replaced with injection: _objc_retain_fixup */
/* Function Stack Size: 0x20 bytes */

ID AntForestWaterSchedulePanel::tableView_cellForRowAtIndexPath_
             (ID param_1,SEL param_2,ID param_3,ID param_4)

{
  undefined *puVar1;
  undefined *puVar2;
  ID IVar3;
  ID IVar4;
  ID IVar5;
  ID IVar6;
  ID IVar7;
  ID IVar8;
  undefined8 uVar9;
  undefined8 uVar10;
  undefined8 uVar11;
  undefined8 uVar12;
  ID local_128;
  ID local_98;
  undefined8 local_68;
  undefined8 local_60;
  ID local_58;
  ID local_50;
  undefined8 local_48;
  undefined8 local_40;
  ID local_38;
  ID local_30;
  long local_28;
  
  local_28 = *(long *)PTR____stack_chk_guard_00124230;
  IVar3 = objc_stub::dequeueReusableCellWithIdentifier_(param_3,&cf_waterTime);
  if (IVar3 == 0) {
    IVar4 = _objc_alloc(PTR__OBJC_CLASS___UITableViewCell_00141738);
    local_128 = UITableViewCell::initWithStyle_reuseIdentifier_(IVar4,0,&cf_waterTime);
    local_98 = local_128;
  }
  else {
    local_128 = IVar3;
  }
  IVar4 = (*(code *)PTR__objc_retain_00124190)(local_128);
  if (IVar3 == 0) {
    (*(code *)PTR__objc_release_00124188)(local_98);
  }
  (*(code *)PTR__objc_release_00124188)(IVar3);
  IVar3 = AntForestManager::sharedInstance((ID)PTR_AntForestManager_001416e8);
  IVar5 = AntForestManager::waterScheduledTimes(IVar3);
  IVar6 = objc_stub::row(param_4);
  IVar6 = objc_stub::objectAtIndexedSubscript_(IVar5,IVar6);
  (*(code *)PTR__objc_release_00124188)(IVar5);
  (*(code *)PTR__objc_release_00124188)(IVar3);
  IVar3 = _objc_alloc(PTR__OBJC_CLASS___NSMutableAttributedString_00141740);
  puVar1 = PTR__NSFontAttributeName_00124030;
  local_48 = *(undefined8 *)PTR__NSFontAttributeName_00124030;
  IVar5 = UIFont::monospacedDigitSystemFontOfSize_weight_
                    ((ID)PTR__OBJC_CLASS___UIFont_001416b8,0x4032000000000000,
                     *(undefined8 *)PTR__UIFontWeightSemibold_00124078);
  puVar2 = PTR__NSForegroundColorAttributeName_00124038;
  local_40 = *(undefined8 *)PTR__NSForegroundColorAttributeName_00124038;
  local_38 = IVar5;
  IVar7 = UIColor::labelColor((ID)PTR__OBJC_CLASS___UIColor_001416a8);
  local_30 = IVar7;
  IVar8 = NSDictionary::dictionaryWithObjects_forKeys_count_
                    ((ID)PTR__OBJC_CLASS___NSDictionary_00141748,&local_38,&local_48);
  IVar3 = NSMutableAttributedString::initWithString_attributes_(IVar3,IVar6);
  (*(code *)PTR__objc_release_00124188)(IVar8);
  (*(code *)PTR__objc_release_00124188)(IVar7);
  (*(code *)PTR__objc_release_00124188)(IVar5);
  IVar5 = _objc_alloc(PTR__OBJC_CLASS___NSAttributedString_00141750);
  local_68 = *(undefined8 *)puVar1;
  IVar6 = UIFont::systemFontOfSize_weight_
                    ((ID)PTR__OBJC_CLASS___UIFont_001416b8,0x4028000000000000,
                     *(undefined8 *)PTR__UIFontWeightRegular_00124070);
  local_60 = *(undefined8 *)puVar2;
  local_58 = IVar6;
  IVar7 = UIColor::secondaryLabelColor((ID)PTR__OBJC_CLASS___UIColor_001416a8);
  local_50 = IVar7;
  IVar8 = NSDictionary::dictionaryWithObjects_forKeys_count_
                    ((ID)PTR__OBJC_CLASS___NSDictionary_00141748,&local_58,&local_68,2);
  IVar5 = NSAttributedString::initWithString_attributes_(IVar5,&::cf_space_s_);
  (*(code *)PTR__objc_release_00124188)(IVar8);
  (*(code *)PTR__objc_release_00124188)(IVar7);
  (*(code *)PTR__objc_release_00124188)(IVar6);
  NSMutableAttributedString::appendAttributedString_(IVar3,IVar5);
  IVar5 = UITableViewCell::textLabel(IVar4);
  UITableViewCell::setAttributedText_(IVar5,IVar3);
  (*(code *)PTR__objc_release_00124188)(IVar5);
  IVar3 = UIImage::systemImageNamed_((ID)PTR__OBJC_CLASS___UIImage_00141758,&cf_clock_fill);
  IVar5 = UITableViewCell::imageView(IVar4);
  UITableViewCell::setImage_(IVar5,IVar3);
  (*(code *)PTR__objc_release_00124188)(IVar5);
  (*(code *)PTR__objc_release_00124188)(IVar3);
  IVar3 = UIColor::colorWithRed_green_blue_alpha_
                    ((ID)PTR__OBJC_CLASS___UIColor_001416a8,DAT_000ec260,DAT_000ec258,DAT_000ec250);
  IVar5 = UITableViewCell::imageView(IVar4);
  UITableViewCell::setTintColor_(IVar5,IVar3);
  (*(code *)PTR__objc_release_00124188)(IVar5);
  (*(code *)PTR__objc_release_00124188)(IVar3);
  IVar3 = UIButton::buttonWithType_((ID)PTR__OBJC_CLASS___UIButton_001416e0,1);
  uVar10 = 0;
  uVar12 = 0x4042000000000000;
  uVar11 = 0x4042000000000000;
  uVar9 = _CGRectMake(0);
  UIButton::setFrame_(IVar3,uVar9,uVar10,uVar11,uVar12);
  IVar5 = UIImageSymbolConfiguration::configurationWithPointSize_weight_
                    ((ID)PTR__OBJC_CLASS___UIImageSymbolConfiguration_00141760,0x4030000000000000,4)
  ;
  IVar5 = UIImage::systemImageNamed_withConfiguration_
                    ((ID)PTR__OBJC_CLASS___UIImage_00141758,&cf_trash,IVar5);
  UIButton::setImage_forState_(IVar3,IVar5,0);
  (*(code *)PTR__objc_release_00124188)(IVar5);
  IVar5 = UIColor::colorWithRed_green_blue_alpha_
                    ((ID)PTR__OBJC_CLASS___UIColor_001416a8,DAT_000ec268,0x3fd0000000000000,
                     0x3fd0000000000000,0x3ff0000000000000);
  UIButton::setTintColor_(IVar3);
  (*(code *)PTR__objc_release_00124188)(IVar5);
  IVar5 = objc_stub::row(param_4);
  UIButton::setTag_(IVar3,IVar5);
  UIButton::addTarget_action_forControlEvents_
            (IVar3,param_1,PTR_s_handleDeleteButton__001414d8,0x40);
  UITableViewCell::setAccessoryView_(IVar4,IVar3);
  IVar3 = (*(code *)PTR__objc_retain_00124190)(IVar4);
  if (*(long *)PTR____stack_chk_guard_00124230 - local_28 != 0) {
                    /* WARNING: Subroutine does not return */
    ___stack_chk_fail(*(long *)PTR____stack_chk_guard_00124230 - local_28);
  }
  return IVar3;
}

