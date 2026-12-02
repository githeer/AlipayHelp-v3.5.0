
/* WARNING: Function: _objc_storeStrong replaced with injection: _objc_store_fixup */
/* WARNING: Function: _objc_retainAutoreleasedReturnValue replaced with injection:
   _objc_retain_fixup */

void _saveWaterDailyCounts(undefined8 param_1)

{
  ID self;
  
  self = NSUserDefaults::standardUserDefaults((ID)PTR__OBJC_CLASS___NSUserDefaults_001416c8);
  NSUserDefaults::setObject_forKey_(self,param_1,&cf_waterDailyCounts);
  (*(code *)PTR__objc_release_00124188)(self);
  return;
}

