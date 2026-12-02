
/* WARNING: Function: _objc_storeStrong replaced with injection: _objc_store_fixup */
/* WARNING: Function: _objc_retainAutoreleasedReturnValue replaced with injection:
   _objc_retain_fixup */

void ___30__AntForestLogPanel_clearLogs__block_invoke_2(long param_1)

{
  ID IVar1;
  ID IVar2;
  
  IVar1 = AntForestManager::sharedInstance((ID)PTR_AntForestManager_001416e8);
  IVar2 = AntForestManager::logRecord(IVar1);
  objc_stub::removeAllObjects(IVar2);
  (*(code *)PTR__objc_release_00124188)(IVar2);
  IVar2 = NSUserDefaults::standardUserDefaults((ID)PTR__OBJC_CLASS___NSUserDefaults_001416c8);
  NSUserDefaults::removeObjectForKey_(IVar2,&cf_logRecord);
  (*(code *)PTR__objc_release_00124188)(IVar2);
  AntForestManager::clearProbeLogs(IVar1);
  AntForestManager::setTodayCollectedEnergy_(IVar1,0);
  AntForestManager::setTotalCollectedEnergy_(IVar1,0);
  IVar1 = NSUserDefaults::standardUserDefaults((ID)PTR__OBJC_CLASS___NSUserDefaults_001416c8);
  NSUserDefaults::setInteger_forKey_(IVar1,0,&cf_todayCollectedEnergy);
  (*(code *)PTR__objc_release_00124188)(IVar1);
  IVar1 = NSUserDefaults::standardUserDefaults((ID)PTR__OBJC_CLASS___NSUserDefaults_001416c8);
  NSUserDefaults::setInteger_forKey_(IVar1,0,&cf_totalCollectedEnergy);
  (*(code *)PTR__objc_release_00124188)(IVar1);
  objc_stub::refresh(*(ID *)(param_1 + 0x20));
  return;
}

