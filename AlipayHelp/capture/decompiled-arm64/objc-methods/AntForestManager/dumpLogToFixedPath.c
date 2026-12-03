
/* WARNING: Function: _objc_retainAutoreleasedReturnValue replaced with injection:
   _objc_retain_fixup */
/* WARNING: Function: _objc_storeStrong replaced with injection: _objc_store_fixup */
/* Function Stack Size: 0x10 bytes */

bool AntForestManager::dumpLogToFixedPath(ID param_1,SEL param_2)

{
  bool bVar1;
  undefined8 uVar2;
  ID self;
  ID IVar3;
  
  uVar2 = (*(code *)PTR__objc_retain_00124190)(param_1);
  _objc_sync_enter();
  self = logRecord(param_1);
  IVar3 = objc_stub::copy(self);
  (*(code *)PTR__objc_release_00124188)(0);
  (*(code *)PTR__objc_release_00124188)(self);
  _objc_sync_exit(uVar2);
  (*(code *)PTR__objc_release_00124188)(uVar2);
  bVar1 = dumpLogSnapshot_(param_1,IVar3);
  return bVar1;
}

