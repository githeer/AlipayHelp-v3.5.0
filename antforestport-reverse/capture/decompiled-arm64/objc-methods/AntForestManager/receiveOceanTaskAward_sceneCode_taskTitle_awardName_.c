
/* WARNING: Function: _objc_storeStrong replaced with injection: _objc_store_fixup */
/* Function Stack Size: 0x30 bytes */

void AntForestManager::receiveOceanTaskAward_sceneCode_taskTitle_awardName_
               (ID param_1,SEL param_2,ID param_3,ID param_4,ID param_5,ID param_6)

{
  ID IVar1;
  cfstringStruct *local_78;
  
  IVar1 = objc_stub::length(param_4);
  if (IVar1 == 0) {
    local_78 = &cf_ANTOCEAN_TASK;
  }
  else {
    local_78 = (cfstringStruct *)param_4;
  }
  receiveVitalityTaskAward_sceneCode_taskTitle_awardName_
            (param_1,param_3,(ID)local_78,param_5,param_6);
  return;
}

