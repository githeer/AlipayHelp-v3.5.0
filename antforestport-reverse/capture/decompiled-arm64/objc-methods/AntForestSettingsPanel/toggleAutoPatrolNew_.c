
/* WARNING: Function: _objc_storeStrong replaced with injection: _objc_store_fixup */
/* WARNING: Function: _objc_retainAutoreleasedReturnValue replaced with injection:
   _objc_retain_fixup */
/* Function Stack Size: 0x18 bytes */

void AntForestSettingsPanel::toggleAutoPatrolNew_(ID param_1,SEL param_2,ID param_3)

{
  undefined *self;
  ID IVar1;
  ID IVar2;
  
  IVar1 = objc_stub::isOn(param_3);
  IVar2 = AntForestManager::sharedInstance((ID)PTR_AntForestManager_001416e8);
  AntForestManager::setEnableAutoPatrolNew_(IVar2,(bool)IVar1);
  (*(code *)PTR__objc_release_00124188)(IVar2);
  IVar1 = NSUserDefaults::standardUserDefaults((ID)PTR__OBJC_CLASS___NSUserDefaults_001416c8);
  IVar2 = objc_stub::isOn(param_3);
  NSUserDefaults::setBool_forKey_(IVar1,IVar2,&cf_enableAutoPatrolNew);
  (*(code *)PTR__objc_release_00124188)(IVar1);
  IVar1 = AntForestManager::sharedInstance((ID)PTR_AntForestManager_001416e8);
  self = PTR__OBJC_CLASS___NSString_001416d0;
  objc_stub::isOn(param_3);
  IVar2 = NSString::stringWithFormat_((ID)self,&cfstringStruct_00127538);
  AntForestManager::recordStage_(IVar1,IVar2);
  (*(code *)PTR__objc_release_00124188)(IVar2);
  (*(code *)PTR__objc_release_00124188)(IVar1);
  return;
}

