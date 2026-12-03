
/* WARNING: Function: _objc_storeStrong replaced with injection: _objc_store_fixup */
/* WARNING: Function: _objc_retainAutoreleasedReturnValue replaced with injection:
   _objc_retain_fixup */
/* Function Stack Size: 0x28 bytes */

void AntForestSchedulePanel::tableView_commitEditingStyle_forRowAtIndexPath_
               (ID param_1,SEL param_2,ID param_3,long_long param_4,ID param_5)

{
  ID IVar1;
  ID self;
  ID self_00;
  ID local_20;
  long local_18;
  
  local_18 = *(long *)PTR____stack_chk_guard_00124230;
  if (param_4 == 1) {
    IVar1 = AntForestManager::sharedInstance((ID)PTR_AntForestManager_001416e8);
    self = AntForestManager::scheduledTimes(IVar1);
    self_00 = objc_stub::mutableCopy(self);
    (*(code *)PTR__objc_release_00124188)(self);
    (*(code *)PTR__objc_release_00124188)(IVar1);
    IVar1 = objc_stub::row(param_5);
    objc_stub::removeObjectAtIndex_(self_00,IVar1);
    IVar1 = AntForestManager::sharedInstance((ID)PTR_AntForestManager_001416e8);
    AntForestManager::setScheduledTimes_(IVar1,self_00);
    (*(code *)PTR__objc_release_00124188)(IVar1);
    IVar1 = NSUserDefaults::standardUserDefaults((ID)PTR__OBJC_CLASS___NSUserDefaults_001416c8);
    NSUserDefaults::setObject_forKey_(IVar1,self_00,&cf_scheduledCollectTimes);
    (*(code *)PTR__objc_release_00124188)(IVar1);
    local_20 = param_5;
    IVar1 = NSArray::arrayWithObjects_count_((ID)PTR__OBJC_CLASS___NSArray_001416f8,&local_20,1);
    objc_stub::deleteRowsAtIndexPaths_withRowAnimation_(param_3,IVar1,100);
    (*(code *)PTR__objc_release_00124188)(IVar1);
    updateEmptyState(param_1);
  }
  if (*(long *)PTR____stack_chk_guard_00124230 - local_18 != 0) {
                    /* WARNING: Subroutine does not return */
    ___stack_chk_fail(*(long *)PTR____stack_chk_guard_00124230 - local_18);
  }
  return;
}

