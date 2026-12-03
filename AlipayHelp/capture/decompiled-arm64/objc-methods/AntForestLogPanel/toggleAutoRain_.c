
/* WARNING: Function: _objc_storeStrong replaced with injection: _objc_store_fixup */
/* WARNING: Function: _objc_retainAutoreleasedReturnValue replaced with injection:
   _objc_retain_fixup */
/* Function Stack Size: 0x18 bytes */

void AntForestLogPanel::toggleAutoRain_(ID param_1,SEL param_2,ID param_3)

{
  ID IVar1;
  ID IVar2;
  
  IVar1 = AntForestManager::sharedInstance((ID)PTR_AntForestManager_001416e8);
  IVar2 = objc_stub::isOn(param_3);
  AntForestManager::setEnableAutoRain_(IVar1,(bool)IVar2);
  IVar1 = NSUserDefaults::standardUserDefaults((ID)PTR__OBJC_CLASS___NSUserDefaults_001416c8);
  IVar2 = objc_stub::isOn(param_3);
  NSUserDefaults::setBool_forKey_(IVar1,IVar2,&cf_enableAutoRain);
  (*(code *)PTR__objc_release_00124188)(IVar1);
  return;
}

