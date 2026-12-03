
/* WARNING: Function: _objc_retainAutoreleasedReturnValue replaced with injection:
   _objc_retain_fixup */

void ___52__AntForestManager_checkAndResetTodayEnergyIfNeeded__block_invoke(void)

{
  ID self;
  
  self = NSNotificationCenter::defaultCenter((ID)PTR__OBJC_CLASS___NSNotificationCenter_001417a8);
  NSNotificationCenter::postNotificationName_object_(self,&cf_LogUpdated,0);
  (*(code *)PTR__objc_release_00124188)(self);
  return;
}

