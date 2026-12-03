
/* WARNING: Function: _objc_retainAutoreleasedReturnValue replaced with injection:
   _objc_retain_fixup */
/* WARNING: Function: _objc_storeStrong replaced with injection: _objc_store_fixup */
/* WARNING: Restarted to delay deadcode elimination for space: ram */

void _initDailyTaskCache(void)

{
  undefined *puVar1;
  ID IVar2;
  ID IVar3;
  ID IVar4;
  ID IVar5;
  undefined *local_68;
  byte local_4c;
  
  IVar2 = _getCurrentDateString();
  if (_gDailyLoggedClaimKeys == 0) {
    IVar3 = NSMutableSet::set((ID)PTR__OBJC_CLASS___NSMutableSet_001418d8);
    IVar4 = _gDailyLoggedClaimKeys;
    _gDailyLoggedClaimKeys = IVar3;
    (*(code *)PTR__objc_release_00124188)(IVar4);
  }
  IVar4 = objc_stub::isEqualToString_(_gDailyTaskDate,IVar2);
  if ((((IVar4 & 1) == 0) || (_gDailyCompletedTasks == 0)) || (_gDailyFailedTasks == 0)) {
    IVar4 = objc_stub::length(_gDailyTaskDate);
    local_4c = 0;
    if (IVar4 != 0) {
      IVar4 = objc_stub::isEqualToString_(_gDailyTaskDate,IVar2);
      local_4c = (byte)IVar4 ^ 1;
    }
    _gDailyTaskDate = IVar2;
    objc_stub::removeAllObjects(_gDailyLoggedClaimKeys);
    if (_gFarmTaskRetryCounts == 0) {
      IVar3 = NSMutableDictionary::dictionary((ID)PTR__OBJC_CLASS___NSMutableDictionary_00141868);
      IVar4 = _gFarmTaskRetryCounts;
      _gFarmTaskRetryCounts = IVar3;
      (*(code *)PTR__objc_release_00124188)(IVar4);
    }
    else {
      objc_stub::removeAllObjects(_gFarmTaskRetryCounts);
    }
    if (_gVitalityTaskRetryCounts == 0) {
      IVar3 = NSMutableDictionary::dictionary((ID)PTR__OBJC_CLASS___NSMutableDictionary_00141868);
      IVar4 = _gVitalityTaskRetryCounts;
      _gVitalityTaskRetryCounts = IVar3;
      (*(code *)PTR__objc_release_00124188)(IVar4);
    }
    else {
      objc_stub::removeAllObjects(_gVitalityTaskRetryCounts);
    }
    IVar4 = NSUserDefaults::standardUserDefaults((ID)PTR__OBJC_CLASS___NSUserDefaults_001416c8);
    IVar3 = NSUserDefaults::stringForKey_(IVar4,&cf_vitality_task_cache_date);
    IVar3 = NSUserDefaults::isEqualToString_(IVar3,IVar2);
    if (((IVar3 & 1) == 0) || ((local_4c & 1) != 0)) {
      IVar5 = NSMutableSet::set((ID)PTR__OBJC_CLASS___NSMutableSet_001418d8);
      IVar3 = _gDailyCompletedTasks;
      _gDailyCompletedTasks = IVar5;
      (*(code *)PTR__objc_release_00124188)(IVar3);
      IVar5 = NSMutableSet::set((ID)PTR__OBJC_CLASS___NSMutableSet_001418d8);
      IVar3 = _gDailyFailedTasks;
      _gDailyFailedTasks = IVar5;
      (*(code *)PTR__objc_release_00124188)(IVar3);
      if (_vitalityTaskQueue != 0) {
        objc_stub::removeAllObjects(_vitalityTaskQueue);
      }
      _vitalityTaskRunning = 0;
      _gCurrentExecutingTaskKey = 0;
      _gCurrentExecutingTaskTitle = 0;
      _gCurrentExecutingTaskAwardName = 0;
      _gCurrentExecutingTaskIsMultiStage = 0;
      NSUserDefaults::setObject_forKey_(IVar4,IVar2,&cf_vitality_task_cache_date);
      puVar1 = PTR____NSArray0__struct_00124328;
      NSUserDefaults::setObject_forKey_
                (IVar4,PTR____NSArray0__struct_00124328,&cf_vitality_daily_completed);
      NSUserDefaults::setObject_forKey_(IVar4,puVar1,&cf_vitality_daily_failed);
      NSUserDefaults::synchronize(IVar4);
    }
    else {
      local_68 = (undefined *)NSUserDefaults::objectForKey_(IVar4,&cf_vitality_daily_completed);
      if (local_68 == (undefined *)0x0) {
        local_68 = PTR____NSArray0__struct_00124328;
      }
      IVar3 = NSMutableSet::setWithArray_((ID)PTR__OBJC_CLASS___NSMutableSet_001418d8,local_68);
      IVar2 = _gDailyCompletedTasks;
      _gDailyCompletedTasks = IVar3;
      (*(code *)PTR__objc_release_00124188)(IVar2);
      IVar3 = NSMutableSet::set((ID)PTR__OBJC_CLASS___NSMutableSet_001418d8);
      IVar2 = _gDailyFailedTasks;
      _gDailyFailedTasks = IVar3;
      (*(code *)PTR__objc_release_00124188)(IVar2);
      NSUserDefaults::setObject_forKey_
                (IVar4,PTR____NSArray0__struct_00124328,&cf_vitality_daily_failed);
      NSUserDefaults::synchronize(IVar4);
    }
    if ((local_4c & 1) != 0) {
      IVar2 = AntForestManager::sharedInstance((ID)PTR_AntForestManager_001416e8);
      AntForestManager::setRewardTaskBridge_(IVar2,0);
    }
  }
  return;
}

