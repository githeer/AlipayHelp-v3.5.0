
/* WARNING: Function: _objc_storeStrong replaced with injection: _objc_store_fixup */
/* WARNING: Function: _objc_retainAutoreleasedReturnValue replaced with injection:
   _objc_retain_fixup */

void ___37__AntForestIntervalPanel_viewDidLoad__block_invoke_23(long param_1)

{
  bool bVar1;
  ID IVar2;
  ID self;
  float extraout_s0;
  double dVar3;
  
  objc_stub::value(*(ID *)(param_1 + 0x20));
  IVar2 = AntForestManager::sharedInstance((ID)PTR_AntForestManager_001416e8);
  AntForestManager::setCollectInterval_(IVar2,(double)((long)extraout_s0 * 0x3c));
  self = NSUserDefaults::standardUserDefaults((ID)PTR__OBJC_CLASS___NSUserDefaults_001416c8);
  NSUserDefaults::setInteger_forKey_(self,(long)extraout_s0,&cf_backgroundIntervalMinutes);
  (*(code *)PTR__objc_release_00124188)(self);
  bVar1 = AntForestManager::enableAutoCollect(IVar2);
  if (((bVar1 & 1) != 0) &&
     (bVar1 = AntForestManager::enableBackgroundLoop(IVar2), (bVar1 & 1) != 0)) {
    dVar3 = AntForestManager::collectInterval(IVar2);
    AntForestManager::startAutoCollectTimerWithInterval_(IVar2,dVar3);
  }
  objc_stub::dismissViewControllerAnimated_completion_(*(ID *)(param_1 + 0x28),1);
  return;
}

