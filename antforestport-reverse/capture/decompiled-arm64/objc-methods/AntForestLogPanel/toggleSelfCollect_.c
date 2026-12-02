
/* WARNING: Function: _objc_storeStrong replaced with injection: _objc_store_fixup */
/* WARNING: Function: _objc_retainAutoreleasedReturnValue replaced with injection:
   _objc_retain_fixup */
/* Function Stack Size: 0x18 bytes */

void AntForestLogPanel::toggleSelfCollect_(ID param_1,SEL param_2,ID param_3)

{
  bool bVar1;
  bool bVar2;
  undefined *self;
  bool bVar3;
  bool bVar4;
  ID IVar5;
  ID IVar6;
  ID IVar7;
  ID local_48;
  ID local_38;
  
  IVar5 = AntForestManager::sharedInstance((ID)PTR_AntForestManager_001416e8);
  IVar6 = objc_stub::isOn(param_3);
  AntForestManager::setEnableSelfCollect_(IVar5,(bool)IVar6);
  IVar6 = NSUserDefaults::standardUserDefaults((ID)PTR__OBJC_CLASS___NSUserDefaults_001416c8);
  IVar7 = objc_stub::isOn(param_3);
  NSUserDefaults::setBool_forKey_(IVar6,IVar7,&cf_enableSelfCollect);
  (*(code *)PTR__objc_release_00124188)(IVar6);
  self = PTR__OBJC_CLASS___NSString_001416d0;
  objc_stub::isOn(param_3);
  IVar6 = NSString::stringWithFormat_((ID)self,&cf_6eS);
  AntForestManager::recordStage_(IVar5,IVar6);
  (*(code *)PTR__objc_release_00124188)(IVar6);
  IVar6 = objc_stub::isOn(param_3);
  bVar2 = false;
  bVar1 = false;
  bVar3 = false;
  if ((IVar6 & 1) != 0) {
    bVar4 = AntForestManager::enableAutoCollect(IVar5);
    bVar3 = false;
    if ((bVar4 & 1) != 0) {
      local_38 = AntForestManager::jsBridge(IVar5);
      bVar2 = true;
      bVar3 = false;
      if (local_38 != 0) {
        local_48 = AntForestManager::myUserId(IVar5);
        bVar1 = true;
        IVar6 = objc_stub::length(local_48);
        bVar3 = IVar6 != 0;
      }
    }
  }
  if (bVar1) {
    (*(code *)PTR__objc_release_00124188)(local_48);
  }
  if (bVar2) {
    (*(code *)PTR__objc_release_00124188)(local_38);
  }
  if (bVar3) {
    AntForestManager::recordStage_(IVar5,0x127918);
    AntForestManager::queryMyBubbles(IVar5);
  }
  return;
}

