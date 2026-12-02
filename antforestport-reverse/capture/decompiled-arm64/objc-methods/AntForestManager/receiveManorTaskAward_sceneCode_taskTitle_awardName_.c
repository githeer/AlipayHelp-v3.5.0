
/* WARNING: Function: _objc_storeStrong replaced with injection: _objc_store_fixup */
/* Function Stack Size: 0x30 bytes */

void AntForestManager::receiveManorTaskAward_sceneCode_taskTitle_awardName_
               (ID param_1,SEL param_2,ID param_3,ID param_4,ID param_5,ID param_6)

{
  bool bVar1;
  ID IVar2;
  
  bVar1 = enableAutoManor(param_1);
  if (((bVar1 & 1) != 0) && (IVar2 = objc_stub::length(param_3), IVar2 != 0)) {
    receiveManorFarmTaskAwardWithTaskId_title_(param_1,param_3,param_5);
  }
  return;
}

