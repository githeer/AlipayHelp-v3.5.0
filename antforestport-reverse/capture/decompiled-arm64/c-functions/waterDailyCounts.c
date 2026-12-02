
/* WARNING: Function: _objc_retainAutoreleasedReturnValue replaced with injection:
   _objc_retain_fixup */
/* WARNING: Function: _objc_storeStrong replaced with injection: _objc_store_fixup */
/* WARNING: Function: _objc_autoreleaseReturnValue replaced with injection: _objc_retain_fixup */

ID _waterDailyCounts(void)

{
  ID IVar1;
  undefined8 uVar2;
  ID self;
  ID IVar3;
  undefined *puVar4;
  undefined *local_50;
  
  IVar1 = NSUserDefaults::standardUserDefaults((ID)PTR__OBJC_CLASS___NSUserDefaults_001416c8);
  uVar2 = _waterTodayKey();
  self = NSUserDefaults::stringForKey_(IVar1,&cf_waterDailyDate);
  IVar3 = NSUserDefaults::isEqualToString_(self,uVar2);
  (*(code *)PTR__objc_release_00124188)(self);
  if ((IVar3 & 1) == 0) {
    NSUserDefaults::setObject_forKey_(IVar1,uVar2,&cf_waterDailyDate);
    NSUserDefaults::setObject_forKey_
              (IVar1,PTR____NSDictionary0__struct_00124330,&cf_waterDailyCounts);
  }
  puVar4 = (undefined *)NSUserDefaults::dictionaryForKey_(IVar1,&cf_waterDailyCounts);
  if (puVar4 == (undefined *)0x0) {
    local_50 = PTR____NSDictionary0__struct_00124330;
  }
  else {
    local_50 = puVar4;
  }
  IVar1 = (*(code *)PTR__objc_retain_00124190)(local_50);
  (*(code *)PTR__objc_release_00124188)(puVar4);
  IVar1 = objc_stub::mutableCopy(IVar1);
  return IVar1;
}

