
/* WARNING: Function: _objc_storeStrong replaced with injection: _objc_store_fixup */
/* WARNING: Function: _objc_retainAutoreleasedReturnValue replaced with injection:
   _objc_retain_fixup */
/* WARNING: Function: _objc_loadWeakRetained replaced with injection: _objc_load_fixup */

void ___46__AntForestSettingsPanel_showRewardTimePicker__block_invoke(long param_1)

{
  ID IVar1;
  ID IVar2;
  
  IVar2 = *(ID *)(param_1 + 0x20);
  IVar1 = objc_stub::date(*(ID *)(param_1 + 0x28));
  IVar2 = objc_stub::stringFromDate_(IVar2);
  (*(code *)PTR__objc_release_00124188)(IVar1);
  IVar1 = AntForestManager::sharedInstance((ID)PTR_AntForestManager_001416e8);
  AntForestManager::setRewardTaskStartTime_(IVar1,IVar2);
  (*(code *)PTR__objc_release_00124188)(IVar1);
  IVar1 = NSUserDefaults::standardUserDefaults((ID)PTR__OBJC_CLASS___NSUserDefaults_001416c8);
  NSUserDefaults::setObject_forKey_(IVar1,IVar2,&cf_rewardTaskStartTime);
  (*(code *)PTR__objc_release_00124188)(IVar1);
  IVar1 = AntForestManager::sharedInstance((ID)PTR_AntForestManager_001416e8);
  IVar2 = NSString::stringWithFormat_((ID)PTR__OBJC_CLASS___NSString_001416d0,&cf_VYR);
  AntForestManager::recordStage_(IVar1,IVar2);
  (*(code *)PTR__objc_release_00124188)(IVar2);
  (*(code *)PTR__objc_release_00124188)(IVar1);
  IVar1 = *(ID *)(param_1 + 0x30);
  objc_stub::updateRewardButtonDetail(IVar1);
  (*(code *)PTR__objc_release_00124188)(IVar1);
  return;
}

