
/* WARNING: Function: _objc_retainAutoreleasedReturnValue replaced with injection:
   _objc_retain_fixup */
/* Function Stack Size: 0x10 bytes */

void AntForestSchedulePanel::updateEmptyState(ID param_1,SEL param_2)

{
  ID IVar1;
  ID self;
  ID IVar2;
  ID self_00;
  
  IVar1 = AntForestManager::sharedInstance((ID)PTR_AntForestManager_001416e8);
  self = AntForestManager::scheduledTimes(IVar1);
  IVar2 = objc_stub::count(self);
  self_00 = emptyLabel(param_1);
  objc_stub::setHidden_(self_00,(ulong)(IVar2 != 0));
  (*(code *)PTR__objc_release_00124188)(self_00);
  (*(code *)PTR__objc_release_00124188)(self);
  (*(code *)PTR__objc_release_00124188)(IVar1);
  return;
}

