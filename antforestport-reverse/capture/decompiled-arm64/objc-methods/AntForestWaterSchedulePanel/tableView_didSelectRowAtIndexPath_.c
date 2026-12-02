
/* WARNING: Function: _objc_storeStrong replaced with injection: _objc_store_fixup */
/* WARNING: Function: _objc_retainAutoreleasedReturnValue replaced with injection:
   _objc_retain_fixup */
/* WARNING: Restarted to delay deadcode elimination for space: stack */
/* Function Stack Size: 0x20 bytes */

void AntForestWaterSchedulePanel::tableView_didSelectRowAtIndexPath_
               (ID param_1,SEL param_2,ID param_3,ID param_4)

{
  undefined *self;
  ID IVar1;
  ID IVar2;
  ID IVar3;
  undefined8 uVar4;
  undefined8 local_178;
  undefined8 local_170;
  ID local_160;
  undefined *local_120;
  undefined4 local_118;
  undefined4 local_114;
  code *local_110;
  undefined *local_108;
  undefined8 local_100;
  undefined8 local_f8;
  undefined8 local_f0;
  undefined1 auStack_e8 [24];
  undefined1 auStack_d0 [8];
  undefined8 local_c8;
  undefined8 local_c0;
  undefined8 local_b8;
  undefined8 local_b0;
  ID local_a8;
  undefined8 local_a0;
  undefined8 uStack_98;
  undefined8 local_88;
  undefined8 uStack_80;
  ID local_78;
  ID local_70;
  byte local_61;
  ID local_60;
  undefined8 local_58;
  ID local_50;
  ID local_48;
  ID local_40;
  ID local_38;
  SEL local_30;
  ID local_28;
  
  local_40 = param_4;
  local_38 = param_3;
  local_30 = param_2;
  local_28 = param_1;
  objc_stub::deselectRowAtIndexPath_animated_(param_3,param_4,1);
  IVar1 = AntForestManager::sharedInstance((ID)PTR_AntForestManager_001416e8);
  IVar2 = AntForestManager::waterScheduledTimes(IVar1);
  IVar3 = objc_stub::row(local_40);
  local_48 = objc_stub::objectAtIndexedSubscript_(IVar2,IVar3);
  (*(code *)PTR__objc_release_00124188)(IVar2);
  (*(code *)PTR__objc_release_00124188)(IVar1);
  local_50 = _objc_alloc_init(PTR__OBJC_CLASS___NSDateFormatter_00141728);
  NSDateFormatter::setDateFormat_(local_50,&cf_HH_mm);
  IVar1 = objc_stub::dateFromString_(local_50,local_48);
  local_61 = 0;
  if (IVar1 == 0) {
    local_160 = NSDate::date((ID)PTR__OBJC_CLASS___NSDate_00141768);
    local_60 = local_160;
  }
  else {
    local_160 = IVar1;
  }
  local_61 = IVar1 == 0;
  local_58 = (*(code *)PTR__objc_retain_00124190)(local_160);
  if ((local_61 & 1) != 0) {
    (*(code *)PTR__objc_release_00124188)(local_60);
  }
  (*(code *)PTR__objc_release_00124188)(IVar1);
  local_70 = UIAlertController::alertControllerWithTitle_message_preferredStyle_
                       ((ID)PTR__OBJC_CLASS___UIAlertController_00141770,&cf_O9e_eGm4le,0,1);
  local_78 = _objc_alloc_init(PTR__OBJC_CLASS___UIViewController_00141778);
  local_178 = 0x4070e00000000000;
  uVar4 = 0x4064000000000000;
  local_170 = 0x4064000000000000;
  local_a0 = _CGSizeMake();
  uStack_98 = uVar4;
  local_88 = local_a0;
  uStack_80 = uVar4;
  objc_stub::setPreferredContentSize_(local_78,local_a0,uVar4);
  IVar1 = _objc_alloc(PTR__OBJC_CLASS___UIDatePicker_00141710);
  uVar4 = 0;
  local_c8 = _CGRectMake(0);
  local_c0 = uVar4;
  local_b8 = local_178;
  local_b0 = local_170;
  local_a8 = UIDatePicker::initWithFrame_(IVar1,local_c8,uVar4,local_178,local_170);
  UIDatePicker::setDatePickerMode_(local_a8,0);
  objc_stub::setPreferredDatePickerStyle_(local_a8,1);
  objc_stub::setDate_(local_a8,local_58);
  IVar1 = objc_stub::view(local_78);
  objc_stub::addSubview_(IVar1,local_a8);
  (*(code *)PTR__objc_release_00124188)(IVar1);
  objc_stub::setValue_forKey_(local_70,local_78,&cf_contentViewController);
  _objc_initWeak(auStack_d0,local_28);
  IVar1 = local_70;
  IVar2 = UIAlertAction::actionWithTitle_style_handler_
                    ((ID)PTR__OBJC_CLASS___UIAlertAction_00141780,&cf_Sm,1,0);
  objc_stub::addAction_(IVar1);
  (*(code *)PTR__objc_release_00124188)(IVar2);
  IVar1 = local_70;
  self = PTR__OBJC_CLASS___UIAlertAction_00141780;
  local_120 = PTR___NSConcreteStackBlock_00124210;
  local_118 = 0xc2000000;
  local_114 = 0;
  local_110 = ___65__AntForestWaterSchedulePanel_tableView_didSelectRowAtIndexPath___block_invoke;
  local_108 = &___block_descriptor_64_e8_32s40s48s56w_e23_v16__0__UIAlertAction_8l;
  local_100 = (*(code *)PTR__objc_retain_00124190)(local_50);
  local_f8 = (*(code *)PTR__objc_retain_00124190)(local_a8);
  local_f0 = (*(code *)PTR__objc_retain_00124190)(local_40);
  _objc_copyWeak(auStack_e8,auStack_d0);
  IVar2 = UIAlertAction::actionWithTitle_style_handler_((ID)self,&cf_OX_O9e,0,&local_120);
  objc_stub::addAction_(IVar1);
  (*(code *)PTR__objc_release_00124188)(IVar2);
  objc_stub::presentViewController_animated_completion_(local_28,local_70,1,0);
  _objc_destroyWeak(auStack_e8);
  local_f0 = 0;
  local_f8 = 0;
  local_100 = 0;
  _objc_destroyWeak(auStack_d0);
  return;
}

