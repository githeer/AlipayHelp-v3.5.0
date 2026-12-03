
/* WARNING: Function: _objc_storeStrong replaced with injection: _objc_store_fixup */
/* WARNING: Function: _objc_retainAutoreleasedReturnValue replaced with injection:
   _objc_retain_fixup */
/* Function Stack Size: 0x20 bytes */

bool AntForestManager::isAnimalEnergyCollectedTodayForCode_name_
               (ID param_1,SEL param_2,ID param_3,ID param_4)

{
  bool bVar1;
  ID IVar2;
  ID self;
  ID IVar3;
  byte local_11;
  
  IVar2 = _getCurrentDateString();
  self = NSUserDefaults::standardUserDefaults((ID)PTR__OBJC_CLASS___NSUserDefaults_001416c8);
  IVar3 = NSUserDefaults::stringForKey_(self,&cf_todayAnimalEnergyCollectedDate);
  IVar2 = objc_stub::isEqualToString_(IVar2,IVar3);
  if ((IVar2 & 1) == 0) {
    IVar2 = objc_stub::length(param_3);
    if (IVar2 != 0) {
      IVar2 = NSString::stringWithFormat_((ID)PTR__OBJC_CLASS___NSString_001416d0,&cf_animal______);
      IVar3 = objc_stub::containsObject_(_todayCollectedAnimalKeys,IVar2);
      if (((IVar3 & 1) == 0) && (IVar2 = NSUserDefaults::boolForKey_(self,IVar2), (IVar2 & 1) == 0))
      {
        bVar1 = false;
      }
      else {
        local_11 = 1;
        bVar1 = true;
      }
      if (bVar1) goto LAB_000562e8;
    }
    IVar2 = objc_stub::length(param_4);
    if (IVar2 != 0) {
      IVar2 = NSString::stringWithFormat_((ID)PTR__OBJC_CLASS___NSString_001416d0,&cf_animal______);
      IVar3 = objc_stub::containsObject_(_todayCollectedAnimalKeys,IVar2);
      if (((IVar3 & 1) == 0) && (IVar2 = NSUserDefaults::boolForKey_(self,IVar2), (IVar2 & 1) == 0))
      {
        bVar1 = false;
      }
      else {
        local_11 = 1;
        bVar1 = true;
      }
      if (bVar1) goto LAB_000562e8;
    }
    local_11 = 0;
  }
  else {
    local_11 = 1;
  }
LAB_000562e8:
  return local_11 & 1;
}

