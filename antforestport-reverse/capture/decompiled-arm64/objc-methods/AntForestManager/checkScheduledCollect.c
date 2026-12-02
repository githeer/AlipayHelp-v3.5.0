
/* WARNING: Function: _objc_retainAutoreleasedReturnValue replaced with injection:
   _objc_retain_fixup */
/* WARNING: Function: _objc_storeStrong replaced with injection: _objc_store_fixup */
/* Function Stack Size: 0x10 bytes */

void AntForestManager::checkScheduledCollect(ID param_1,SEL param_2)

{
  bool bVar1;
  bool bVar2;
  ID IVar3;
  ID IVar4;
  ID IVar5;
  ID IVar6;
  ID IVar7;
  double extraout_d0;
  double local_a8;
  uint local_7c;
  
  checkAndResetTodayEnergyIfNeeded(param_1);
  bVar2 = enableAutoCollect(param_1);
  if ((bVar2 & 1) != 0) {
    IVar3 = NSDate::date((ID)PTR__OBJC_CLASS___NSDate_00141768);
    IVar4 = _objc_alloc_init(PTR__OBJC_CLASS___NSDateFormatter_00141728);
    IVar5 = NSLocale::localeWithLocaleIdentifier_
                      ((ID)PTR__OBJC_CLASS___NSLocale_00141870,&cf_en_US_POSIX);
    NSDateFormatter::setLocale_(IVar4);
    (*(code *)PTR__objc_release_00124188)(IVar5);
    NSDateFormatter::setDateFormat_(IVar4,&cf_HH_mm);
    IVar5 = NSDateFormatter::stringFromDate_(IVar4,IVar3);
    NSDateFormatter::setDateFormat_(IVar4,&cf_yyyy_MM_ddHH_mm);
    IVar4 = NSDateFormatter::stringFromDate_(IVar4,IVar3);
    bVar2 = enableScheduledCollect(param_1);
    local_7c = 0;
    if ((bVar2 & 1) != 0) {
      IVar6 = scheduledTimes(param_1);
      IVar7 = objc_stub::containsObject_(IVar6,IVar5);
      local_7c = (uint)IVar7;
      (*(code *)PTR__objc_release_00124188)(IVar6);
    }
    IVar6 = NSDateFormatter::isEqualToString_(IVar5,&cf_07_00);
    bVar1 = false;
    IVar7 = NSDateFormatter::hasPrefix_(IVar5,&cf_07_);
    if ((IVar7 & 1) != 0) {
      IVar5 = NSDateFormatter::substringFromIndex_(IVar5,3);
      IVar7 = NSDateFormatter::integerValue(IVar5);
      (*(code *)PTR__objc_release_00124188)(IVar5);
      if (((0 < (long)IVar7) && ((long)IVar7 < 0x1f)) &&
         (bVar2 = isScanRunning(param_1), (bVar2 & 1) == 0)) {
        if (_lastCollectStartedAt == 0) {
          local_a8 = 999.0;
        }
        else {
          NSDate::timeIntervalSinceDate_(IVar3,_lastCollectStartedAt);
          local_a8 = extraout_d0;
        }
        bVar1 = 300.0 <= local_a8;
      }
    }
    if (((((local_7c & 1) != 0) || ((IVar6 & 1) != 0)) || (bVar1)) &&
       (IVar3 = objc_stub::isEqualToString_(_lastScheduledMinute,IVar4), (IVar3 & 1) == 0)) {
      _lastScheduledMinute = IVar4;
      if ((IVar6 & 1) == 0) {
        if (bVar1) {
          IVar3 = NSString::stringWithFormat_((ID)PTR__OBJC_CLASS___NSString_001416d0,&cf__);
          recordStage_(param_1,IVar3);
          (*(code *)PTR__objc_release_00124188)(IVar3);
          autoCollectBubblesWithRush_(param_1,1);
        }
        else {
          IVar3 = NSString::stringWithFormat_((ID)PTR__OBJC_CLASS___NSString_001416d0,&cf__e6eS);
          recordStage_(param_1,IVar3);
          (*(code *)PTR__objc_release_00124188)(IVar3);
          autoCollectBubblesWithRush_(param_1,1);
        }
      }
      else {
        recordStage_(param_1,0x12baf8);
        autoCollectBubblesWithRush_(param_1,1);
      }
    }
  }
  return;
}

