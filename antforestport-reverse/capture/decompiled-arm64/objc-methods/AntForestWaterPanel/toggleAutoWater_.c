
/* WARNING: Function: _objc_storeStrong replaced with injection: _objc_store_fixup */
/* WARNING: Function: _objc_retainAutoreleasedReturnValue replaced with injection:
   _objc_retain_fixup */
/* Function Stack Size: 0x18 bytes */

void AntForestWaterPanel::toggleAutoWater_(ID param_1,SEL param_2,ID param_3)

{
  ID IVar1;
  ID IVar2;
  ID IVar3;
  
  IVar1 = AntForestManager::sharedInstance((ID)PTR_AntForestManager_001416e8);
  IVar2 = objc_stub::isOn(param_3);
  AntForestManager::setEnableAutoWater_(IVar1,(bool)IVar2);
  IVar2 = NSUserDefaults::standardUserDefaults((ID)PTR__OBJC_CLASS___NSUserDefaults_001416c8);
  IVar3 = objc_stub::isOn(param_3);
  NSUserDefaults::setBool_forKey_(IVar2,IVar3,&cf_enableAutoWater);
  (*(code *)PTR__objc_release_00124188)(IVar2);
  IVar2 = objc_stub::isOn(param_3);
  if ((IVar2 & 1) == 0) {
    IVar2 = AntForestManager::scheduledWaterTimer(IVar1);
    objc_stub::invalidate(IVar2);
    (*(code *)PTR__objc_release_00124188)(IVar2);
    AntForestManager::setScheduledWaterTimer_(IVar1,0);
  }
  else {
    AntForestManager::startScheduledWaterTimer(IVar1);
  }
  return;
}

