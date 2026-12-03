
/* WARNING: Function: _objc_storeStrong replaced with injection: _objc_store_fixup */
/* Function Stack Size: 0x28 bytes */

void AntForestManager::finishManorTask_sceneCode_taskTitle_
               (ID param_1,SEL param_2,ID param_3,ID param_4,ID param_5)

{
  bool bVar1;
  ID IVar2;
  
  bVar1 = enableAutoManor(param_1);
  if (((bVar1 & 1) != 0) && (IVar2 = objc_stub::length(param_3), IVar2 != 0)) {
    doManorFarmTaskWithBizKey_(param_1,param_3);
  }
  return;
}

