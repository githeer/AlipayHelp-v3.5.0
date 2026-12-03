
/* WARNING: Function: _objc_retainAutoreleasedReturnValue replaced with injection:
   _objc_retain_fixup */
/* WARNING: Function: _objc_storeStrong replaced with injection: _objc_store_fixup */

void _saveDailyTaskCache(void)

{
  ID IVar1;
  ID IVar2;
  
  IVar1 = objc_stub::length(_gDailyTaskDate);
  if (IVar1 != 0) {
    IVar1 = NSUserDefaults::standardUserDefaults((ID)PTR__OBJC_CLASS___NSUserDefaults_001416c8);
    NSUserDefaults::setObject_forKey_(IVar1,_gDailyTaskDate,&cf_vitality_task_cache_date);
    IVar2 = objc_stub::allObjects(_gDailyCompletedTasks);
    NSUserDefaults::setObject_forKey_(IVar1,IVar2,&cf_vitality_daily_completed);
    (*(code *)PTR__objc_release_00124188)(IVar2);
    IVar2 = objc_stub::allObjects(_gDailyFailedTasks);
    NSUserDefaults::setObject_forKey_(IVar1,IVar2,&cf_vitality_daily_failed);
    (*(code *)PTR__objc_release_00124188)(IVar2);
    NSUserDefaults::synchronize(IVar1);
  }
  return;
}

