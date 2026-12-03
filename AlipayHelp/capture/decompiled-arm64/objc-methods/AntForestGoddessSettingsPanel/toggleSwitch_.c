
/* WARNING: Function: _objc_storeStrong replaced with injection: _objc_store_fixup */
/* WARNING: Function: _objc_retainAutoreleasedReturnValue replaced with injection:
   _objc_retain_fixup */
/* Function Stack Size: 0x18 bytes */

void AntForestGoddessSettingsPanel::toggleSwitch_(ID param_1,SEL param_2,ID param_3)

{
  undefined *puVar1;
  ID IVar2;
  ID IVar3;
  ID IVar4;
  
  IVar2 = _objc_getAssociatedObject(param_3,PTR_s_toggleSwitch__001415f8);
  IVar3 = objc_stub::length(IVar2);
  if (IVar3 != 0) {
    IVar3 = NSUserDefaults::standardUserDefaults((ID)PTR__OBJC_CLASS___NSUserDefaults_001416c8);
    IVar4 = objc_stub::isOn(param_3);
    NSUserDefaults::setBool_forKey_(IVar3,IVar4,IVar2);
    (*(code *)PTR__objc_release_00124188)(IVar3);
    IVar3 = AntForestManager::sharedInstance((ID)PTR_AntForestManager_001416e8);
    puVar1 = PTR__OBJC_CLASS___NSNumber_001417d0;
    IVar4 = objc_stub::isOn(param_3);
    IVar4 = NSNumber::numberWithBool_((ID)puVar1,IVar4 & 0xffffffff);
    objc_stub::setValue_forKey_(IVar3,IVar4,IVar2);
    (*(code *)PTR__objc_release_00124188)(IVar4);
    (*(code *)PTR__objc_release_00124188)(IVar3);
    IVar2 = AntForestManager::sharedInstance((ID)PTR_AntForestManager_001416e8);
    puVar1 = PTR__OBJC_CLASS___NSString_001416d0;
    objc_stub::isOn(param_3);
    IVar3 = NSString::stringWithFormat_((ID)puVar1,&cfstringStruct_00126d98);
    AntForestManager::recordStage_(IVar2,IVar3);
    (*(code *)PTR__objc_release_00124188)(IVar3);
    (*(code *)PTR__objc_release_00124188)(IVar2);
  }
  return;
}

