
/* WARNING: Function: _objc_retainAutoreleasedReturnValue replaced with injection:
   _objc_retain_fixup */
/* Function Stack Size: 0x10 bytes */

void AntForestManager::queryVitalityTaskListThrottled(ID param_1,SEL param_2)

{
  ID self;
  double extraout_d0;
  
  self = NSDate::date((ID)PTR__OBJC_CLASS___NSDate_00141768);
  NSDate::timeIntervalSince1970(self);
  (*(code *)PTR__objc_release_00124188)(self);
  if (60.0 <= extraout_d0 - _queryVitalityTaskListThrottled_lastThrottledQuery) {
    _queryVitalityTaskListThrottled_lastThrottledQuery = extraout_d0;
    queryVitalityTaskListWithForce_(param_1,1);
  }
  return;
}

