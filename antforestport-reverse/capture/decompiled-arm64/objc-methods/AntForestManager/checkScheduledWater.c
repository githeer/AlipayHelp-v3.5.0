
/* WARNING: Function: _objc_retainAutoreleasedReturnValue replaced with injection:
   _objc_retain_fixup */
/* WARNING: Function: _objc_storeStrong replaced with injection: _objc_store_fixup */
/* Function Stack Size: 0x10 bytes */

void AntForestManager::checkScheduledWater(ID param_1,SEL param_2)

{
  bool bVar1;
  ID IVar2;
  ID IVar3;
  ID IVar4;
  
  bVar1 = enableAutoWater(param_1);
  if ((bVar1 & 1) != 0) {
    IVar2 = _objc_alloc_init(PTR__OBJC_CLASS___NSDateFormatter_00141728);
    NSDateFormatter::setDateFormat_(IVar2,&cf_HH_mm);
    IVar3 = NSDate::date((ID)PTR__OBJC_CLASS___NSDate_00141768);
    IVar4 = NSDateFormatter::stringFromDate_(IVar2);
    (*(code *)PTR__objc_release_00124188)(IVar3);
    IVar3 = waterScheduledTimes(param_1);
    IVar4 = objc_stub::containsObject_(IVar3,IVar4);
    (*(code *)PTR__objc_release_00124188)(IVar3);
    if ((IVar4 & 1) != 0) {
      NSDateFormatter::setDateFormat_(IVar2,&cf_yyyy_MM_ddHH_mm);
      IVar3 = NSDate::date((ID)PTR__OBJC_CLASS___NSDate_00141768);
      IVar2 = NSDateFormatter::stringFromDate_(IVar2);
      (*(code *)PTR__objc_release_00124188)(IVar3);
      IVar3 = objc_stub::isEqualToString_(_lastWaterScheduledMinute,IVar2);
      if ((IVar3 & 1) == 0) {
        _lastWaterScheduledMinute = IVar2;
        startWateringSelectedFriendsWithReason_(param_1,0x12b7f8);
      }
    }
  }
  return;
}

