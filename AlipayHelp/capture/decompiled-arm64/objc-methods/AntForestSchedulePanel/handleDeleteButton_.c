
/* WARNING: Function: _objc_storeStrong replaced with injection: _objc_store_fixup */
/* WARNING: Function: _objc_retainAutoreleasedReturnValue replaced with injection:
   _objc_retain_fixup */
/* Function Stack Size: 0x18 bytes */

void AntForestSchedulePanel::handleDeleteButton_(ID param_1,SEL param_2,ID param_3)

{
  ID IVar1;
  ID IVar2;
  ID self;
  ID self_00;
  
  IVar1 = objc_stub::tag(param_3);
  IVar2 = AntForestManager::sharedInstance((ID)PTR_AntForestManager_001416e8);
  self = AntForestManager::scheduledTimes(IVar2);
  self_00 = objc_stub::mutableCopy(self);
  (*(code *)PTR__objc_release_00124188)(self);
  (*(code *)PTR__objc_release_00124188)(IVar2);
  IVar2 = objc_stub::count(self_00);
  if (IVar1 < IVar2) {
    objc_stub::removeObjectAtIndex_(self_00,IVar1 - IVar2,IVar1);
    IVar1 = AntForestManager::sharedInstance((ID)PTR_AntForestManager_001416e8);
    AntForestManager::setScheduledTimes_(IVar1,self_00);
    (*(code *)PTR__objc_release_00124188)(IVar1);
    IVar1 = NSUserDefaults::standardUserDefaults((ID)PTR__OBJC_CLASS___NSUserDefaults_001416c8);
    NSUserDefaults::setObject_forKey_(IVar1,self_00,&cf_scheduledCollectTimes);
    (*(code *)PTR__objc_release_00124188)(IVar1);
    IVar1 = tableView(param_1);
    objc_stub::reloadData(IVar1);
    (*(code *)PTR__objc_release_00124188)(IVar1);
    updateEmptyState(param_1);
  }
  return;
}

