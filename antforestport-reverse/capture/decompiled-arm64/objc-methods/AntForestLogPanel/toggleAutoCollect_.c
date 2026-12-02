
/* WARNING: Function: _objc_storeStrong replaced with injection: _objc_store_fixup */
/* WARNING: Function: _objc_retainAutoreleasedReturnValue replaced with injection:
   _objc_retain_fixup */
/* Function Stack Size: 0x18 bytes */

void AntForestLogPanel::toggleAutoCollect_(ID param_1,SEL param_2,ID param_3)

{
  cfstringStruct *pcVar1;
  undefined *self;
  bool bVar2;
  bool bVar3;
  ID IVar4;
  ID IVar5;
  ID IVar6;
  double local_90;
  
  IVar4 = AntForestManager::sharedInstance((ID)PTR_AntForestManager_001416e8);
  IVar5 = objc_stub::isOn(param_3);
  AntForestManager::setEnableAutoCollect_(IVar4,(bool)IVar5);
  IVar5 = objc_stub::isOn(param_3);
  pcVar1 = &cf_L_N;
  if ((IVar5 & 1) == 0) {
    pcVar1 = &cf__sQ;
  }
  IVar5 = statusLabel(param_1);
  objc_stub::setText_(IVar5,pcVar1);
  (*(code *)PTR__objc_release_00124188)(IVar5);
  IVar5 = NSUserDefaults::standardUserDefaults((ID)PTR__OBJC_CLASS___NSUserDefaults_001416c8);
  IVar6 = objc_stub::isOn(param_3);
  NSUserDefaults::setBool_forKey_(IVar5,IVar6,&cf_enableAutoCollect);
  (*(code *)PTR__objc_release_00124188)(IVar5);
  self = PTR__OBJC_CLASS___NSString_001416d0;
  objc_stub::isOn(param_3);
  IVar5 = NSString::stringWithFormat_((ID)self,&cf_6eS);
  AntForestManager::recordStage_(IVar4,IVar5);
  (*(code *)PTR__objc_release_00124188)(IVar5);
  IVar5 = objc_stub::isOn(param_3);
  if ((IVar5 & 1) == 0) {
    AntForestManager::stopAutoCollectTimer(IVar4);
    IVar5 = AntForestManager::scheduledCollectTimer(IVar4);
    objc_stub::invalidate(IVar5);
    (*(code *)PTR__objc_release_00124188)(IVar5);
    AntForestManager::setScheduledCollectTimer_(IVar4,0);
  }
  else {
    bVar3 = AntForestManager::enableBackgroundLoop(IVar4);
    if ((bVar3 & 1) != 0) {
      local_90 = AntForestManager::collectInterval(IVar4);
      if (local_90 == 0.0) {
        local_90 = 300.0;
      }
      AntForestManager::startAutoCollectTimerWithInterval_(IVar4,local_90);
    }
    AntForestManager::startScheduledCollectTimer(IVar4);
    bVar3 = AntForestManager::enableBackgroundLoop(IVar4);
    bVar2 = false;
    if ((bVar3 & 1) == 0) {
      IVar5 = AntForestManager::jsBridge(IVar4);
      bVar2 = IVar5 != 0;
      (*(code *)PTR__objc_release_00124188)(IVar5);
    }
    if (bVar2) {
      AntForestManager::autoCollectBubbles(IVar4);
    }
  }
  return;
}

