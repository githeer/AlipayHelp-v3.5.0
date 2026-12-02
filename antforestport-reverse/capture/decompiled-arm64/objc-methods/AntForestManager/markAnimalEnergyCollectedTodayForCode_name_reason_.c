
/* WARNING: Function: _objc_storeStrong replaced with injection: _objc_store_fixup */
/* WARNING: Function: _objc_retainAutoreleasedReturnValue replaced with injection:
   _objc_retain_fixup */
/* Function Stack Size: 0x28 bytes */

void AntForestManager::markAnimalEnergyCollectedTodayForCode_name_reason_
               (ID param_1,SEL param_2,ID param_3,ID param_4,ID param_5)

{
  undefined8 uVar1;
  ID IVar2;
  ID IVar3;
  ID IVar4;
  double extraout_d0;
  cfstringStruct *local_c0;
  cfstringStruct *local_b8;
  
  uVar1 = _getCurrentDateString();
  IVar2 = NSUserDefaults::standardUserDefaults((ID)PTR__OBJC_CLASS___NSUserDefaults_001416c8);
  NSUserDefaults::setObject_forKey_(IVar2,uVar1,&cf_todayAnimalEnergyCollectedDate);
  if (_todayCollectedAnimalKeys == 0) {
    IVar3 = NSMutableSet::set((ID)PTR__OBJC_CLASS___NSMutableSet_001418d8);
    IVar4 = _todayCollectedAnimalKeys;
    _todayCollectedAnimalKeys = IVar3;
    (*(code *)PTR__objc_release_00124188)(IVar4);
  }
  IVar4 = objc_stub::length(param_3);
  if (IVar4 != 0) {
    IVar4 = NSString::stringWithFormat_((ID)PTR__OBJC_CLASS___NSString_001416d0,&cf_animal______);
    objc_stub::addObject_(_todayCollectedAnimalKeys,IVar4);
    NSUserDefaults::setBool_forKey_(IVar2,1,IVar4);
  }
  IVar4 = objc_stub::length(param_4);
  if (IVar4 != 0) {
    IVar4 = NSString::stringWithFormat_((ID)PTR__OBJC_CLASS___NSString_001416d0,&cf_animal______);
    objc_stub::addObject_(_todayCollectedAnimalKeys,IVar4);
    NSUserDefaults::setBool_forKey_(IVar2,1,IVar4);
  }
  NSUserDefaults::synchronize(IVar2);
  IVar2 = NSDate::date((ID)PTR__OBJC_CLASS___NSDate_00141768);
  NSDate::timeIntervalSince1970(IVar2);
  (*(code *)PTR__objc_release_00124188)(IVar2);
  if (300.0 < extraout_d0 - _markAnimalEnergyCollectedTodayForCode_name_reason__lastLockLogTime) {
    _markAnimalEnergyCollectedTodayForCode_name_reason__lastLockLogTime = extraout_d0;
    IVar2 = objc_stub::length(param_4);
    if (IVar2 == 0) {
      IVar2 = objc_stub::length(param_3);
      if (IVar2 == 0) {
        local_c0 = &cf__bO4O;
      }
      else {
        local_c0 = (cfstringStruct *)param_3;
      }
      local_b8 = local_c0;
    }
    else {
      local_b8 = (cfstringStruct *)param_4;
    }
    (*(code *)PTR__objc_retain_00124190)(local_b8);
    IVar2 = NSString::stringWithFormat_((ID)PTR__OBJC_CLASS___NSString_001416d0,&::cf_e);
    recordStage_(param_1,IVar2);
    (*(code *)PTR__objc_release_00124188)(IVar2);
  }
  return;
}

