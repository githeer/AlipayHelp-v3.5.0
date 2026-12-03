
/* WARNING: Function: _objc_retainAutoreleasedReturnValue replaced with injection:
   _objc_retain_fixup */
/* WARNING: Function: _objc_storeStrong replaced with injection: _objc_store_fixup */
/* WARNING: Restarted to delay deadcode elimination for space: stack */
/* Function Stack Size: 0x10 bytes */

void AntForestSettingsPanel::showRewardTimePicker(ID param_1,SEL param_2)

{
  undefined *self;
  ID IVar1;
  cfstringStruct *pcVar2;
  ID IVar3;
  undefined8 uVar4;
  undefined8 local_180;
  undefined8 local_178;
  ID local_168;
  ID local_158;
  cfstringStruct *local_148;
  undefined *local_118;
  undefined4 local_110;
  undefined4 local_10c;
  code *local_108;
  undefined *local_100;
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
  byte local_51;
  ID local_50;
  undefined8 local_48;
  ID local_40;
  undefined8 local_38;
  SEL local_30;
  ID local_28;
  
  local_30 = param_2;
  local_28 = param_1;
  IVar1 = AntForestManager::sharedInstance((ID)PTR_AntForestManager_001416e8);
  pcVar2 = (cfstringStruct *)AntForestManager::rewardTaskStartTime(IVar1);
  if (pcVar2 == (cfstringStruct *)0x0) {
    local_148 = &cf_07_00;
  }
  else {
    local_148 = pcVar2;
  }
  local_38 = (*(code *)PTR__objc_retain_00124190)(local_148);
  (*(code *)PTR__objc_release_00124188)(pcVar2);
  (*(code *)PTR__objc_release_00124188)(IVar1);
  local_40 = _objc_alloc_init(PTR__OBJC_CLASS___NSDateFormatter_00141728);
  NSDateFormatter::setDateFormat_(local_40,&cf_HH_mm);
  IVar1 = objc_stub::dateFromString_(local_40,local_38);
  local_51 = 0;
  local_61 = 0;
  if (IVar1 == 0) {
    local_168 = objc_stub::dateFromString_(local_40,&cf_07_00);
    local_51 = 1;
    local_50 = local_168;
    if (local_168 == 0) {
      local_168 = NSDate::date((ID)PTR__OBJC_CLASS___NSDate_00141768);
      local_61 = 1;
      local_60 = local_168;
    }
    local_158 = local_168;
  }
  else {
    local_158 = IVar1;
  }
  local_48 = (*(code *)PTR__objc_retain_00124190)(local_158);
  if ((local_61 & 1) != 0) {
    (*(code *)PTR__objc_release_00124188)(local_60);
  }
  if ((local_51 & 1) != 0) {
    (*(code *)PTR__objc_release_00124188)(local_50);
  }
  (*(code *)PTR__objc_release_00124188)(IVar1);
  local_70 = UIAlertController::alertControllerWithTitle_message_preferredStyle_
                       ((ID)PTR__OBJC_CLASS___UIAlertController_00141770,&cfstringStruct_001273b8,
                        &cf_bke,1);
  local_78 = _objc_alloc_init(PTR__OBJC_CLASS___UIViewController_00141778);
  local_180 = 0x4070e00000000000;
  uVar4 = 0x4064000000000000;
  local_178 = 0x4064000000000000;
  local_a0 = _CGSizeMake();
  uStack_98 = uVar4;
  local_88 = local_a0;
  uStack_80 = uVar4;
  objc_stub::setPreferredContentSize_(local_78,local_a0,uVar4);
  IVar1 = _objc_alloc(PTR__OBJC_CLASS___UIDatePicker_00141710);
  uVar4 = 0;
  local_c8 = _CGRectMake(0);
  local_c0 = uVar4;
  local_b8 = local_180;
  local_b0 = local_178;
  local_a8 = UIDatePicker::initWithFrame_(IVar1,local_c8,uVar4,local_180,local_178);
  UIDatePicker::setDatePickerMode_(local_a8,0);
  objc_stub::setPreferredDatePickerStyle_(local_a8,1);
  objc_stub::setDate_(local_a8,local_48);
  IVar1 = objc_stub::view(local_78);
  objc_stub::addSubview_(IVar1,local_a8);
  (*(code *)PTR__objc_release_00124188)(IVar1);
  objc_stub::setValue_forKey_(local_70,local_78,&cf_contentViewController);
  _objc_initWeak(auStack_d0,local_28);
  IVar1 = local_70;
  IVar3 = UIAlertAction::actionWithTitle_style_handler_
                    ((ID)PTR__OBJC_CLASS___UIAlertAction_00141780,&cf_Sm,1,0);
  objc_stub::addAction_(IVar1);
  (*(code *)PTR__objc_release_00124188)(IVar3);
  IVar1 = local_70;
  self = PTR__OBJC_CLASS___UIAlertAction_00141780;
  local_118 = PTR___NSConcreteStackBlock_00124210;
  local_110 = 0xc2000000;
  local_10c = 0;
  local_108 = ___46__AntForestSettingsPanel_showRewardTimePicker__block_invoke;
  local_100 = &___block_descriptor_56_e8_32s40s48w_e23_v16__0__UIAlertAction_8l;
  local_f8 = (*(code *)PTR__objc_retain_00124190)(local_40);
  local_f0 = (*(code *)PTR__objc_retain_00124190)(local_a8);
  _objc_copyWeak(auStack_e8,auStack_d0);
  IVar3 = UIAlertAction::actionWithTitle_style_handler_
                    ((ID)self,&cfstringStruct_00125918,0,&local_118);
  objc_stub::addAction_(IVar1);
  (*(code *)PTR__objc_release_00124188)(IVar3);
  objc_stub::presentViewController_animated_completion_(local_28,local_70,1,0);
  _objc_destroyWeak(auStack_e8);
  local_f0 = 0;
  local_f8 = 0;
  _objc_destroyWeak(auStack_d0);
  return;
}

