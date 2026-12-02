
/* WARNING: Function: _objc_retainAutoreleasedReturnValue replaced with injection:
   _objc_retain_fixup */
/* WARNING: Function: _objc_storeStrong replaced with injection: _objc_store_fixup */
/* Function Stack Size: 0x10 bytes */

void AntForestSettingsPanel::updateRewardButtonDetail(ID param_1,SEL param_2)

{
  ID IVar1;
  ID self;
  cfstringStruct *pcVar2;
  cfstringStruct *local_60;
  
  IVar1 = rewardButton(param_1);
  (*(code *)PTR__objc_release_00124188)();
  if (IVar1 != 0) {
    IVar1 = rewardButton(param_1);
    self = objc_stub::viewWithTag_(IVar1,0x3ea);
    (*(code *)PTR__objc_release_00124188)(IVar1);
    if (self != 0) {
      IVar1 = AntForestManager::sharedInstance((ID)PTR_AntForestManager_001416e8);
      pcVar2 = (cfstringStruct *)AntForestManager::rewardTaskStartTime(IVar1);
      if (pcVar2 == (cfstringStruct *)0x0) {
        local_60 = &cf_07_00;
      }
      else {
        local_60 = pcVar2;
      }
      (*(code *)PTR__objc_retain_00124190)(local_60);
      (*(code *)PTR__objc_release_00124188)(pcVar2);
      (*(code *)PTR__objc_release_00124188)(IVar1);
      IVar1 = NSString::stringWithFormat_((ID)PTR__OBJC_CLASS___NSString_001416d0,&cf_ke);
      objc_stub::setText_(self);
      (*(code *)PTR__objc_release_00124188)(IVar1);
    }
  }
  return;
}

