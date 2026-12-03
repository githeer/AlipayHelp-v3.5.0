
/* WARNING: Function: _objc_storeStrong replaced with injection: _objc_store_fixup */
/* WARNING: Function: _objc_retainAutoreleasedReturnValue replaced with injection:
   _objc_retain_fixup */
/* Function Stack Size: 0x18 bytes */

void AntForestWaterPanel::changeAmount_(ID param_1,SEL param_2,ID param_3)

{
  ID IVar1;
  ID IVar2;
  long_long lVar3;
  
  IVar1 = objc_stub::selectedSegmentIndex(param_3);
  IVar2 = AntForestManager::sharedInstance((ID)PTR_AntForestManager_001416e8);
  AntForestManager::setWaterEnergyId_(IVar2,IVar1 + 0x27);
  (*(code *)PTR__objc_release_00124188)(IVar2);
  IVar1 = NSUserDefaults::standardUserDefaults((ID)PTR__OBJC_CLASS___NSUserDefaults_001416c8);
  IVar2 = AntForestManager::sharedInstance((ID)PTR_AntForestManager_001416e8);
  lVar3 = AntForestManager::waterEnergyId(IVar2);
  NSUserDefaults::setInteger_forKey_(IVar1,lVar3,&cf_waterEnergyId);
  (*(code *)PTR__objc_release_00124188)(IVar2);
  (*(code *)PTR__objc_release_00124188)(IVar1);
  return;
}

