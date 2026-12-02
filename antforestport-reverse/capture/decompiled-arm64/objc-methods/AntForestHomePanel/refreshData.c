
/* WARNING: Function: _objc_retainAutoreleasedReturnValue replaced with injection:
   _objc_retain_fixup */
/* WARNING: Function: _objc_storeStrong replaced with injection: _objc_store_fixup */
/* Function Stack Size: 0x10 bytes */

void AntForestHomePanel::refreshData(ID param_1,SEL param_2)

{
  undefined *puVar1;
  ID IVar2;
  ID IVar3;
  ID IVar4;
  undefined8 uVar5;
  ulong uVar6;
  ID local_b0;
  ID local_58;
  
  IVar2 = AntForestManager::sharedInstance((ID)PTR_AntForestManager_001416e8);
  puVar1 = PTR__OBJC_CLASS___NSString_001416d0;
  AntForestManager::todayCollectedEnergy(IVar2);
  IVar3 = NSString::stringWithFormat_((ID)puVar1);
  IVar4 = todayLabel(param_1);
  objc_stub::setText_(IVar4,IVar3);
  (*(code *)PTR__objc_release_00124188)(IVar4);
  (*(code *)PTR__objc_release_00124188)(IVar3);
  puVar1 = PTR__OBJC_CLASS___NSString_001416d0;
  AntForestManager::totalCollectedEnergy(IVar2);
  IVar3 = NSString::stringWithFormat_((ID)puVar1,&cf__ldg);
  IVar4 = totalLabel(param_1);
  objc_stub::setText_(IVar4,IVar3);
  (*(code *)PTR__objc_release_00124188)(IVar4);
  (*(code *)PTR__objc_release_00124188)(IVar3);
  IVar2 = AntForestManager::logRecord(IVar2);
  local_b0 = objc_stub::count(IVar2);
  if (0x3c < (long)local_b0) {
    local_b0 = 0x3c;
  }
  IVar3 = NSMutableArray::arrayWithCapacity_((ID)PTR__OBJC_CLASS___NSMutableArray_00141730,local_b0)
  ;
  setLogs_(param_1,IVar3);
  (*(code *)PTR__objc_release_00124188)(IVar3);
  local_58 = objc_stub::count(IVar2);
  while( true ) {
    local_58 = local_58 - 1;
    IVar3 = objc_stub::count(IVar2);
    if ((long)local_58 < (long)(IVar3 - local_b0) || (long)local_58 < 0) break;
    IVar3 = objc_stub::objectAtIndexedSubscript_(IVar2,local_58);
    uVar5 = _objc_opt_class(PTR__OBJC_CLASS___NSString_001416d0);
    uVar6 = _objc_opt_isKindOfClass(IVar3,uVar5);
    if ((uVar6 & 1) != 0) {
      IVar4 = logs(param_1);
      objc_stub::addObject_(IVar4,IVar3);
      (*(code *)PTR__objc_release_00124188)(IVar4);
    }
  }
  IVar2 = logTable(param_1);
  objc_stub::reloadData(IVar2);
  (*(code *)PTR__objc_release_00124188)(IVar2);
  return;
}

