
/* WARNING: Function: _objc_storeStrong replaced with injection: _objc_store_fixup */
/* WARNING: Function: _objc_retainAutoreleasedReturnValue replaced with injection:
   _objc_retain_fixup */
/* Function Stack Size: 0x18 bytes */

void AntForestLogPanel::toggleScheduledCollect_(ID param_1,SEL param_2,ID param_3)

{
  bool bVar1;
  ID IVar2;
  ID IVar3;
  ID IVar4;
  
  IVar2 = AntForestManager::sharedInstance((ID)PTR_AntForestManager_001416e8);
  IVar3 = objc_stub::isOn(param_3);
  AntForestManager::setEnableScheduledCollect_(IVar2,(bool)IVar3);
  IVar3 = NSUserDefaults::standardUserDefaults((ID)PTR__OBJC_CLASS___NSUserDefaults_001416c8);
  IVar4 = objc_stub::isOn(param_3);
  NSUserDefaults::setBool_forKey_(IVar3,IVar4,&cf_enableScheduledCollect);
  (*(code *)PTR__objc_release_00124188)(IVar3);
  bVar1 = AntForestManager::enableAutoCollect(IVar2);
  if ((bVar1 & 1) != 0) {
    AntForestManager::startScheduledCollectTimer(IVar2);
  }
  return;
}

