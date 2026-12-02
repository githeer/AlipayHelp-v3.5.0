
/* WARNING: Function: _objc_storeStrong replaced with injection: _objc_store_fixup */
/* Function Stack Size: 0x28 bytes */

void AntForestManager::applyOceanTask_sceneCode_taskTitle_
               (ID param_1,SEL param_2,ID param_3,ID param_4,ID param_5)

{
  ID IVar1;
  cfstringStruct *local_68;
  
  IVar1 = objc_stub::length(param_4);
  if (IVar1 == 0) {
    local_68 = &cf_ANTOCEAN_TASK;
  }
  else {
    local_68 = (cfstringStruct *)param_4;
  }
  applyVitalityTask_sceneCode_taskTitle_(param_1,param_3,(ID)local_68,param_5);
  return;
}

