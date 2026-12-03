
/* WARNING: Function: _objc_storeStrong replaced with injection: _objc_store_fixup */
/* WARNING: Function: _objc_retainAutoreleasedReturnValue replaced with injection:
   _objc_retain_fixup */
/* Function Stack Size: 0x18 bytes */

void AntForestLogPanel::toggleBackgroundLoop_(ID param_1,SEL param_2,ID param_3)

{
  undefined *self;
  bool bVar1;
  ID IVar2;
  ID IVar3;
  ID IVar4;
  double local_70;
  
  IVar2 = AntForestManager::sharedInstance((ID)PTR_AntForestManager_001416e8);
  IVar3 = objc_stub::isOn(param_3);
  AntForestManager::setEnableBackgroundLoop_(IVar2,(bool)IVar3);
  IVar3 = NSUserDefaults::standardUserDefaults((ID)PTR__OBJC_CLASS___NSUserDefaults_001416c8);
  IVar4 = objc_stub::isOn(param_3);
  NSUserDefaults::setBool_forKey_(IVar3,IVar4,&cf_enableBackgroundLoop);
  (*(code *)PTR__objc_release_00124188)(IVar3);
  self = PTR__OBJC_CLASS___NSString_001416d0;
  objc_stub::isOn(param_3);
  IVar3 = NSString::stringWithFormat_((ID)self,&cf_6eS);
  AntForestManager::recordStage_(IVar2,IVar3);
  (*(code *)PTR__objc_release_00124188)(IVar3);
  IVar3 = objc_stub::isOn(param_3);
  if (((IVar3 & 1) == 0) || (bVar1 = AntForestManager::enableAutoCollect(IVar2), (bVar1 & 1) == 0))
  {
    AntForestManager::stopAutoCollectTimer(IVar2);
  }
  else {
    local_70 = AntForestManager::collectInterval(IVar2);
    if (local_70 == 0.0) {
      local_70 = 300.0;
    }
    AntForestManager::startAutoCollectTimerWithInterval_(IVar2,local_70);
  }
  return;
}

