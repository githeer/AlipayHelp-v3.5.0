ID AntForestTaskListPanel::tableView_cellForRowAtIndexPath_
             (ID param_1,SEL param_2,ID param_3,ID param_4)
{
  local_50 = objc_stub::dequeueReusableCellWithIdentifier_
                       (param_3,_tableView_cellForRowAtIndexPath__cid);
  if (local_50 == 0) {
    IVar3 = _objc_alloc(PTR__OBJC_CLASS___UITableViewCell_00141738);
    local_50 = UITableViewCell::initWithStyle_reuseIdentifier_
                         (IVar3,3,_tableView_cellForRowAtIndexPath__cid);
  }
  IVar3 = objc_stub::section(param_4);
  bVar1 = true;
  if (-1 < (long)IVar3) {
    IVar4 = levels(param_1);
    IVar5 = objc_stub::count(IVar4);
    bVar1 = (long)IVar5 <= (long)IVar3;
  }
  if (bVar1) {
  }
  else {
    IVar4 = levels(param_1);
    IVar5 = objc_stub::objectAtIndexedSubscript_(IVar4,IVar3);
    IVar4 = objc_stub::row(param_4);
    if (-1 < (long)IVar4) {
      IVar4 = objc_stub::row(param_4);
      IVar6 = objc_stub::count(IVar5);
      if ((long)IVar4 < (long)IVar6) {
        IVar4 = objc_stub::row(param_4);
        IVar4 = objc_stub::objectAtIndexedSubscript_(IVar5,IVar4);
        IVar5 = objc_stub::count(IVar4);
        if (IVar5 == 0) {
          local_128 = &cf___;
        }
        else {
          local_128 = (cfstringStruct *)objc_stub::objectAtIndexedSubscript_(IVar4,IVar5,0);
          local_80 = local_128;
        }
        local_81 = IVar5 != 0;
        IVar5 = UITableViewCell::textLabel(local_50);
        UITableViewCell::setText_(IVar5,local_128);
        if (local_81) {
        }
        IVar5 = UIFont::systemFontOfSize_weight_
                          ((ID)PTR__OBJC_CLASS___UIFont_001416b8,0x402e000000000000,
        IVar6 = UITableViewCell::textLabel(local_50);
        UITableViewCell::setFont_(IVar6,IVar5);
        if (1 < (long)IVar3) {
          local_150 = UIColor::secondaryLabelColor((ID)PTR__OBJC_CLASS___UIColor_001416a8);
          local_a0 = local_150;
        }
        else {
          local_150 = UIColor::labelColor((ID)PTR__OBJC_CLASS___UIColor_001416a8);
          local_90 = local_150;
        }
        IVar5 = UITableViewCell::textLabel(local_50);
        UITableViewCell::setTextColor_(IVar5,local_150);
        if (1 < (long)IVar3) {
        }
        else {
        }
        IVar5 = objc_stub::count(IVar4);
        lVar2 = IVar5 - 2;
        if (IVar5 < 2 || lVar2 == 0) {
          local_168 = &cf___;
        }
        else {
          local_168 = (cfstringStruct *)objc_stub::objectAtIndexedSubscript_(IVar4,lVar2,2);
          local_b0 = local_168;
        }
        local_b1 = IVar5 >= 2 && lVar2 != 0;
        IVar5 = UITableViewCell::detailTextLabel(local_50);
        UITableViewCell::setText_(IVar5,local_168);
        if (local_b1) {
        }
        IVar5 = UIFont::systemFontOfSize_((ID)PTR__OBJC_CLASS___UIFont_001416b8,0x4026000000000000);
        IVar6 = UITableViewCell::detailTextLabel(local_50);
        UITableViewCell::setFont_(IVar6,IVar5);
        IVar5 = UITableViewCell::detailTextLabel(local_50);
        UITableViewCell::setNumberOfLines_(IVar5,2);
        IVar5 = UIColor::secondaryLabelColor((ID)PTR__OBJC_CLASS___UIColor_001416a8);
        IVar6 = UITableViewCell::detailTextLabel(local_50);
        UITableViewCell::setTextColor_(IVar6,IVar5);
        UITableViewCell::setSelectionStyle_(local_50,0);
        IVar5 = objc_stub::count(IVar4);
        lVar2 = IVar5 - 1;
        if (IVar5 == 0 || lVar2 == 0) {
          local_1a8 = &cf___;
        }
        else {
          local_1a8 = (cfstringStruct *)objc_stub::objectAtIndexedSubscript_(IVar4,lVar2,1);
          local_c8 = local_1a8;
        }
        local_c9 = IVar5 != 0 && lVar2 != 0;
        if (local_c9) {
        }
        if ((IVar3 - 1 == 0 || (long)IVar3 < 1) &&
           (IVar5 = objc_stub::length(IVar4,IVar3 - 1), IVar5 != 0)) {
          IVar5 = _objc_alloc_init(PTR__OBJC_CLASS___UISwitch_00141708);
          IVar6 = NSUserDefaults::standardUserDefaults
                            ((ID)PTR__OBJC_CLASS___NSUserDefaults_001416c8);
          IVar4 = NSUserDefaults::boolForKey_(IVar6,IVar4);
          UISwitch::setOn_(IVar5,IVar4);
          IVar4 = objc_stub::row(param_4);
          UISwitch::setTag_(IVar5,IVar3 * 1000 + IVar4);
          UISwitch::addTarget_action_forControlEvents_
                    (IVar5,param_1,PTR_s_toggleTask__00141530,0x1000);
          UITableViewCell::setAccessoryView_(local_50,IVar5);
        }
        else {
          IVar4 = _objc_alloc_init(PTR__OBJC_CLASS___UILabel_001416b0);
          IVar5 = badgeTextForLevel_(param_1,IVar3);
          UILabel::setText_(IVar4);
          IVar5 = UIFont::systemFontOfSize_weight_
                            ((ID)PTR__OBJC_CLASS___UIFont_001416b8,0x4026000000000000,
          UILabel::setFont_(IVar4);
          IVar3 = badgeColorForLevel_(param_1,IVar3);
          UILabel::setTextColor_(IVar4);
          UILabel::sizeToFit(IVar4);
          UITableViewCell::setAccessoryView_(local_50,IVar4);
        }
        return IVar3;
      }
    }
  }
  return local_28;
}