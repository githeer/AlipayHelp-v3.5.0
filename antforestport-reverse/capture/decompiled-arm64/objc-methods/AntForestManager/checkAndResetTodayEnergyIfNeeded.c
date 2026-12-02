
/* WARNING: Function: _objc_retainAutoreleasedReturnValue replaced with injection:
   _objc_retain_fixup */
/* WARNING: Function: _objc_storeStrong replaced with injection: _objc_store_fixup */
/* WARNING: Function: _objc_retainAutoreleaseReturnValue replaced with injection: _objc_retain_fixup
    */
/* Function Stack Size: 0x10 bytes */

void AntForestManager::checkAndResetTodayEnergyIfNeeded(ID param_1,SEL param_2)

{
  undefined *puVar1;
  bool bVar2;
  ID IVar3;
  ID IVar4;
  ID self;
  ID IVar5;
  long_long lVar6;
  undefined8 uVar7;
  
  IVar3 = _getCurrentDateString();
  IVar4 = objc_stub::length(IVar3);
  if (IVar4 != 0) {
    IVar4 = NSUserDefaults::standardUserDefaults((ID)PTR__OBJC_CLASS___NSUserDefaults_001416c8);
    self = NSUserDefaults::stringForKey_(IVar4,&cf_todayCollectedEnergyDate);
    IVar5 = NSUserDefaults::length(self);
    if ((IVar5 == 0) || (IVar5 = NSUserDefaults::isEqualToString_(self,IVar3), (IVar5 & 1) == 0)) {
      lVar6 = todayCollectedEnergy(param_1);
      bVar2 = true;
      if (lVar6 == 0) {
        IVar5 = NSUserDefaults::integerForKey_(IVar4,&cf_todayCollectedEnergy);
        bVar2 = IVar5 != 0;
      }
      setTodayCollectedEnergy_(param_1,0);
      NSUserDefaults::setInteger_forKey_(IVar4,0,&cf_todayCollectedEnergy);
      NSUserDefaults::setObject_forKey_(IVar4,IVar3,&cf_todayCollectedEnergyDate);
      IVar3 = NSUserDefaults::length(self);
      if (IVar3 != 0) {
        NSUserDefaults::removeObjectForKey_(IVar4,&cf_oceanLimitReachedToday);
        NSUserDefaults::removeObjectForKey_(IVar4,&cf_oceanCleanedFriendsToday);
        uVar7 = (*(code *)PTR__objc_retain_00124190)(param_1);
        _objc_sync_enter();
        if (_recordedCollectedBubbles != 0) {
          objc_stub::removeAllObjects(_recordedCollectedBubbles);
        }
        if (_pendingCollectBubbles != 0) {
          objc_stub::removeAllObjects(_pendingCollectBubbles);
        }
        if (_todayCollectedAnimalKeys != 0) {
          objc_stub::removeAllObjects(_todayCollectedAnimalKeys);
        }
        _objc_sync_exit(uVar7);
        (*(code *)PTR__objc_release_00124188)(uVar7);
      }
      NSUserDefaults::synchronize(IVar4);
      if ((bVar2) || (IVar3 = NSUserDefaults::length(self), IVar3 != 0)) {
        puVar1 = PTR___dispatch_main_q_00124240;
        _dispatch_async(PTR___dispatch_main_q_00124240,&___block_literal_global_441);
        (*(code *)PTR__objc_release_00124188)(puVar1);
      }
    }
  }
  return;
}

