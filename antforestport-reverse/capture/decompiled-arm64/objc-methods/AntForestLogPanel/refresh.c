
/* WARNING: Function: _objc_retainAutoreleasedReturnValue replaced with injection:
   _objc_retain_fixup */
/* WARNING: Function: _objc_storeStrong replaced with injection: _objc_store_fixup */
/* Function Stack Size: 0x10 bytes */

int __thiscall AntForestLogPanel::refresh(AntForestLogPanel *this)

{
  undefined *puVar1;
  ID IVar2;
  ID IVar3;
  long_long lVar4;
  ID local_28 [2];
  AntForestLogPanel *local_18;
  
  local_18 = this;
  local_28[0] = AntForestManager::sharedInstance((ID)PTR_AntForestManager_001416e8);
  AntForestManager::checkAndResetTodayEnergyIfNeeded(local_28[0]);
  puVar1 = PTR__OBJC_CLASS___NSString_001416d0;
  AntForestManager::todayCollectedEnergy(local_28[0]);
  IVar2 = NSString::stringWithFormat_((ID)puVar1,&cf_Ne);
  IVar3 = todayLabel((ID)local_18);
  objc_stub::setText_(IVar3,IVar2);
  (*(code *)PTR__objc_release_00124188)(IVar3);
  (*(code *)PTR__objc_release_00124188)(IVar2);
  lVar4 = AntForestManager::totalCollectedEnergy(local_28[0]);
  puVar1 = PTR__OBJC_CLASS___NSString_001416d0;
  if ((long)lVar4 < 1000) {
    AntForestManager::totalCollectedEnergy(local_28[0]);
    IVar2 = NSString::stringWithFormat_((ID)puVar1,&cf___);
    IVar3 = totalLabel((ID)local_18);
    objc_stub::setText_(IVar3,IVar2);
    (*(code *)PTR__objc_release_00124188)(IVar3);
    (*(code *)PTR__objc_release_00124188)(IVar2);
  }
  else {
    AntForestManager::totalCollectedEnergy(local_28[0]);
    IVar2 = NSString::stringWithFormat_((ID)puVar1,&cf___);
    IVar3 = totalLabel((ID)local_18);
    objc_stub::setText_(IVar3,IVar2);
    (*(code *)PTR__objc_release_00124188)(IVar3);
    (*(code *)PTR__objc_release_00124188)(IVar2);
  }
  IVar2 = tableView((ID)local_18);
  objc_stub::reloadData(IVar2);
  (*(code *)PTR__objc_release_00124188)(IVar2);
  return (int)local_28;
}

