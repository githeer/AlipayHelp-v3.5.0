
/* WARNING: Function: _objc_storeStrong replaced with injection: _objc_store_fixup */
/* WARNING: Function: _objc_retainAutoreleasedReturnValue replaced with injection:
   _objc_retain_fixup */
/* WARNING: Function: _objc_autoreleaseReturnValue replaced with injection: _objc_retain_fixup */
/* Function Stack Size: 0x20 bytes */

ID AntForestHomePanel::tableView_cellForRowAtIndexPath_
             (ID param_1,SEL param_2,ID param_3,ID param_4)

{
  ID IVar1;
  ID IVar2;
  ID self;
  ID local_68;
  ID local_40;
  ID local_38;
  
  local_38 = objc_stub::dequeueReusableCellWithIdentifier_
                       (param_3,_tableView_cellForRowAtIndexPath__cid_1361);
  if (local_38 == 0) {
    IVar1 = _objc_alloc(PTR__OBJC_CLASS___UITableViewCell_00141738);
    local_38 = UITableViewCell::initWithStyle_reuseIdentifier_
                         (IVar1,0,_tableView_cellForRowAtIndexPath__cid_1361);
    (*(code *)PTR__objc_release_00124188)(0);
    IVar1 = UIFont::fontWithName_size_
                      ((ID)PTR__OBJC_CLASS___UIFont_001416b8,0x4026000000000000,&cf_Menlo);
    if (IVar1 == 0) {
      local_68 = UIFont::systemFontOfSize_((ID)PTR__OBJC_CLASS___UIFont_001416b8,0x4026000000000000)
      ;
      local_40 = local_68;
    }
    else {
      local_68 = IVar1;
    }
    IVar2 = UITableViewCell::textLabel(local_38);
    UITableViewCell::setFont_(IVar2,local_68);
    (*(code *)PTR__objc_release_00124188)(IVar2);
    if (IVar1 == 0) {
      (*(code *)PTR__objc_release_00124188)(local_40);
    }
    (*(code *)PTR__objc_release_00124188)(IVar1);
    IVar1 = UIColor::colorWithRed_green_blue_alpha_
                      ((ID)PTR__OBJC_CLASS___UIColor_001416a8,DAT_000ec350,DAT_000ec348,DAT_000ec320
                       ,0x3ff0000000000000);
    IVar2 = UITableViewCell::textLabel(local_38);
    UITableViewCell::setTextColor_(IVar2,IVar1);
    (*(code *)PTR__objc_release_00124188)(IVar2);
    (*(code *)PTR__objc_release_00124188)(IVar1);
    IVar1 = UITableViewCell::textLabel(local_38);
    UITableViewCell::setNumberOfLines_(IVar1,2);
    (*(code *)PTR__objc_release_00124188)(IVar1);
    UITableViewCell::setSelectionStyle_(local_38,0);
  }
  IVar1 = logs(param_1);
  IVar2 = objc_stub::row(param_4);
  IVar2 = objc_stub::objectAtIndexedSubscript_(IVar1,IVar2);
  self = UITableViewCell::textLabel(local_38);
  UITableViewCell::setText_(self,IVar2);
  (*(code *)PTR__objc_release_00124188)(self);
  (*(code *)PTR__objc_release_00124188)(IVar2);
  (*(code *)PTR__objc_release_00124188)(IVar1);
  IVar1 = (*(code *)PTR__objc_retain_00124190)(local_38);
  return IVar1;
}

