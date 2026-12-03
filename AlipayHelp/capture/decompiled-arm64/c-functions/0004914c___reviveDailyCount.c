
/* WARNING: Function: _objc_retainAutoreleasedReturnValue replaced with injection:
   _objc_retain_fixup */
/* WARNING: Function: _objc_storeStrong replaced with injection: _objc_store_fixup */

ID _reviveDailyCount(void)

{
  ID self;
  undefined8 uVar1;
  ID IVar2;
  ID IVar3;
  ulong uVar4;
  ID local_18;
  
  self = NSUserDefaults::standardUserDefaults((ID)PTR__OBJC_CLASS___NSUserDefaults_001416c8);
  uVar1 = _getCurrentDateString();
  IVar2 = NSUserDefaults::stringForKey_(self,&cf_autoReviveDate);
  IVar3 = NSUserDefaults::isEqualToString_(IVar2,uVar1);
  (*(code *)PTR__objc_release_00124188)(IVar2);
  if ((IVar3 & 1) == 0) {
    NSUserDefaults::setObject_forKey_(self,uVar1,&cf_autoReviveDate);
    NSUserDefaults::setObject_forKey_
              (self,PTR____NSArray0__struct_00124328,&cf_autoReviveSuccessFriendsToday);
    NSUserDefaults::setBool_forKey_(self,0,&cf_autoReviveLimitReachedToday);
    NSUserDefaults::setInteger_forKey_(self,0,&cf_autoReviveCount);
    NSUserDefaults::synchronize(self);
    objc_stub::removeAllObjects(_reviveQueue);
    objc_stub::removeAllObjects(_reviveQueuedIds);
  }
  IVar2 = NSUserDefaults::boolForKey_(self,&cf_autoReviveLimitReachedToday);
  if ((IVar2 & 1) == 0) {
    IVar2 = NSUserDefaults::arrayForKey_(self,&cf_autoReviveSuccessFriendsToday);
    uVar1 = _objc_opt_class(PTR__OBJC_CLASS___NSArray_001416f8);
    uVar4 = _objc_opt_isKindOfClass(IVar2,uVar1);
    if ((uVar4 & 1) == 0) {
      NSUserDefaults::setObject_forKey_
                (self,PTR____NSArray0__struct_00124328,&cf_autoReviveSuccessFriendsToday);
      NSUserDefaults::setBool_forKey_(self,0,&cf_autoReviveLimitReachedToday);
      NSUserDefaults::setInteger_forKey_(self,0,&cf_autoReviveCount);
      NSUserDefaults::synchronize(self);
      local_18 = 0;
    }
    else {
      local_18 = NSUserDefaults::count(IVar2);
    }
  }
  else {
    local_18 = 6;
  }
  return local_18;
}

