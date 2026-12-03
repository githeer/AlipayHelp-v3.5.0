
/* WARNING: Function: _objc_storeStrong replaced with injection: _objc_store_fixup */
/* WARNING: Function: _objc_retainAutoreleasedReturnValue replaced with injection:
   _objc_retain_fixup */
/* WARNING: Function: _objc_loadWeakRetained replaced with injection: _objc_load_fixup */

void ___41__AntForestGoddessPanel_confirmClearLogs__block_invoke(long param_1)

{
  undefined *self;
  ID IVar1;
  ID IVar2;
  ID IVar3;
  ID IVar4;
  
  IVar1 = AntForestManager::sharedInstance((ID)PTR_AntForestManager_001416e8);
  IVar2 = AntForestManager::logRecord(IVar1);
  objc_stub::removeAllObjects(IVar2);
  (*(code *)PTR__objc_release_00124188)(IVar2);
  IVar2 = NSUserDefaults::standardUserDefaults((ID)PTR__OBJC_CLASS___NSUserDefaults_001416c8);
  NSUserDefaults::removeObjectForKey_(IVar2,&cf_logRecord);
  (*(code *)PTR__objc_release_00124188)(IVar2);
  IVar2 = NSUserDefaults::standardUserDefaults((ID)PTR__OBJC_CLASS___NSUserDefaults_001416c8);
  NSUserDefaults::synchronize(IVar2);
  (*(code *)PTR__objc_release_00124188)(IVar2);
  IVar2 = _objc_alloc_init(PTR__OBJC_CLASS___NSDateFormatter_00141728);
  NSDateFormatter::setDateFormat_(IVar2,&cf_MM_ddHH_mm_ss);
  self = PTR__OBJC_CLASS___NSString_001416d0;
  IVar3 = NSDate::date((ID)PTR__OBJC_CLASS___NSDate_00141768);
  IVar2 = NSDateFormatter::stringFromDate_(IVar2);
  IVar4 = NSString::stringWithFormat_((ID)self,&cf__);
  AntForestManager::recordStage_(IVar1,IVar4);
  (*(code *)PTR__objc_release_00124188)(IVar4);
  (*(code *)PTR__objc_release_00124188)(IVar2);
  (*(code *)PTR__objc_release_00124188)(IVar3);
  IVar1 = *(ID *)(param_1 + 0x20);
  objc_stub::refreshData(IVar1);
  (*(code *)PTR__objc_release_00124188)(IVar1);
  return;
}

