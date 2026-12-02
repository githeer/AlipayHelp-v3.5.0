
/* WARNING: Function: _objc_storeStrong replaced with injection: _objc_store_fixup */
/* WARNING: Function: _objc_retainAutoreleasedReturnValue replaced with injection:
   _objc_retain_fixup */
/* WARNING: Function: _objc_autoreleaseReturnValue replaced with injection: _objc_retain_fixup */
/* Function Stack Size: 0x20 bytes */

ID AntForestGoddessSettingsPanel::tableView_cellForRowAtIndexPath_
             (ID param_1,SEL param_2,ID param_3,ID param_4)

{
  ID IVar1;
  ID IVar2;
  ID IVar3;
  ID IVar4;
  ID local_48;
  
  local_48 = objc_stub::dequeueReusableCellWithIdentifier_
                       (param_3,_tableView_cellForRowAtIndexPath__cid_1717);
  if (local_48 == 0) {
    IVar1 = _objc_alloc(PTR__OBJC_CLASS___UITableViewCell_00141738);
    local_48 = UITableViewCell::initWithStyle_reuseIdentifier_
                         (IVar1,3,_tableView_cellForRowAtIndexPath__cid_1717);
    (*(code *)PTR__objc_release_00124188)(0);
  }
  IVar1 = sections(param_1);
  IVar2 = objc_stub::section(param_4);
  IVar2 = objc_stub::objectAtIndexedSubscript_(IVar1,IVar2);
  IVar3 = objc_stub::objectForKeyedSubscript_(IVar2,&cf_items);
  IVar4 = objc_stub::row(param_4);
  IVar4 = objc_stub::objectAtIndexedSubscript_(IVar3,IVar4);
  (*(code *)PTR__objc_release_00124188)(IVar3);
  (*(code *)PTR__objc_release_00124188)(IVar2);
  (*(code *)PTR__objc_release_00124188)(IVar1);
  IVar1 = objc_stub::objectAtIndexedSubscript_(IVar4);
  IVar2 = objc_stub::objectAtIndexedSubscript_(IVar4,1);
  IVar3 = objc_stub::objectAtIndexedSubscript_(IVar4);
  IVar4 = UITableViewCell::textLabel(local_48);
  UITableViewCell::setText_(IVar4,IVar1);
  (*(code *)PTR__objc_release_00124188)(IVar4);
  IVar1 = UIFont::systemFontOfSize_weight_
                    ((ID)PTR__OBJC_CLASS___UIFont_001416b8,0x402e000000000000,
                     *(undefined8 *)PTR__UIFontWeightMedium_00124068);
  IVar4 = UITableViewCell::textLabel(local_48);
  UITableViewCell::setFont_(IVar4,IVar1);
  (*(code *)PTR__objc_release_00124188)(IVar4);
  (*(code *)PTR__objc_release_00124188)(IVar1);
  IVar1 = UITableViewCell::detailTextLabel(local_48);
  UITableViewCell::setText_(IVar1,IVar2);
  (*(code *)PTR__objc_release_00124188)(IVar1);
  IVar1 = UIFont::systemFontOfSize_((ID)PTR__OBJC_CLASS___UIFont_001416b8,0x4026000000000000);
  IVar2 = UITableViewCell::detailTextLabel(local_48);
  UITableViewCell::setFont_(IVar2,IVar1);
  (*(code *)PTR__objc_release_00124188)(IVar2);
  (*(code *)PTR__objc_release_00124188)(IVar1);
  IVar1 = UITableViewCell::detailTextLabel(local_48);
  UITableViewCell::setNumberOfLines_(IVar1,2);
  (*(code *)PTR__objc_release_00124188)(IVar1);
  IVar1 = UIColor::secondaryLabelColor((ID)PTR__OBJC_CLASS___UIColor_001416a8);
  IVar2 = UITableViewCell::detailTextLabel(local_48);
  UITableViewCell::setTextColor_(IVar2,IVar1);
  (*(code *)PTR__objc_release_00124188)(IVar2);
  (*(code *)PTR__objc_release_00124188)(IVar1);
  UITableViewCell::setSelectionStyle_(local_48,0);
  UITableViewCell::setAccessoryView_(local_48,0);
  UITableViewCell::setAccessoryType_(local_48,0);
  IVar1 = objc_stub::hasPrefix_(IVar3,&cf_ACTION_);
  if ((IVar1 & 1) == 0) {
    IVar1 = objc_stub::length(IVar3);
    if (IVar1 == 0) {
      IVar1 = _objc_alloc_init(PTR__OBJC_CLASS___UILabel_001416b0);
      UILabel::setText_(IVar1,&cf__ceQ);
      IVar2 = UIFont::systemFontOfSize_weight_
                        ((ID)PTR__OBJC_CLASS___UIFont_001416b8,0x4026000000000000,
                         *(undefined8 *)PTR__UIFontWeightMedium_00124068);
      UILabel::setFont_(IVar1);
      (*(code *)PTR__objc_release_00124188)(IVar2);
      IVar2 = UIColor::tertiaryLabelColor((ID)PTR__OBJC_CLASS___UIColor_001416a8);
      UILabel::setTextColor_(IVar1);
      (*(code *)PTR__objc_release_00124188)(IVar2);
      UILabel::sizeToFit(IVar1);
      UITableViewCell::setAccessoryView_(local_48,IVar1);
      IVar1 = UIColor::secondaryLabelColor((ID)PTR__OBJC_CLASS___UIColor_001416a8);
      IVar2 = UITableViewCell::textLabel(local_48);
      UITableViewCell::setTextColor_(IVar2,IVar1);
      (*(code *)PTR__objc_release_00124188)(IVar2);
      (*(code *)PTR__objc_release_00124188)(IVar1);
    }
    else {
      IVar1 = _objc_alloc_init(PTR__OBJC_CLASS___UISwitch_00141708);
      IVar2 = NSUserDefaults::standardUserDefaults((ID)PTR__OBJC_CLASS___NSUserDefaults_001416c8);
      IVar4 = NSUserDefaults::boolForKey_(IVar2,IVar3);
      UISwitch::setOn_(IVar1,IVar4);
      (*(code *)PTR__objc_release_00124188)(IVar2);
      _objc_setAssociatedObject(IVar1,PTR_s_toggleSwitch__001415f8,IVar3,1);
      UISwitch::addTarget_action_forControlEvents_
                (IVar1,param_1,PTR_s_toggleSwitch__001415f8,0x1000);
      UITableViewCell::setAccessoryView_(local_48,IVar1);
      IVar1 = UIColor::labelColor((ID)PTR__OBJC_CLASS___UIColor_001416a8);
      IVar2 = UITableViewCell::textLabel(local_48);
      UITableViewCell::setTextColor_(IVar2,IVar1);
      (*(code *)PTR__objc_release_00124188)(IVar2);
      (*(code *)PTR__objc_release_00124188)(IVar1);
    }
  }
  else {
    UITableViewCell::setAccessoryType_(local_48,1);
    IVar1 = UIColor::labelColor((ID)PTR__OBJC_CLASS___UIColor_001416a8);
    IVar2 = UITableViewCell::textLabel(local_48);
    UITableViewCell::setTextColor_(IVar2,IVar1);
    (*(code *)PTR__objc_release_00124188)(IVar2);
    (*(code *)PTR__objc_release_00124188)(IVar1);
  }
  IVar1 = (*(code *)PTR__objc_retain_00124190)(local_48);
  return IVar1;
}

