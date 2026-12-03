
/* WARNING: Function: _objc_storeStrong replaced with injection: _objc_store_fixup */
/* WARNING: Function: _objc_retainAutoreleasedReturnValue replaced with injection:
   _objc_retain_fixup */
/* Function Stack Size: 0x20 bytes */

long_long AntForestWaterSchedulePanel::tableView_numberOfRowsInSection_
                    (ID param_1,SEL param_2,ID param_3,long_long param_4)

{
  ID IVar1;
  ID self;
  ID IVar2;
  
  IVar1 = AntForestManager::sharedInstance((ID)PTR_AntForestManager_001416e8);
  self = AntForestManager::waterScheduledTimes(IVar1);
  IVar2 = objc_stub::count(self);
  (*(code *)PTR__objc_release_00124188)(self);
  (*(code *)PTR__objc_release_00124188)(IVar1);
  return IVar2;
}

