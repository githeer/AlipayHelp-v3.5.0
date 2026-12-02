
void ___43__AntForestManager_executeNextVitalityTask__block_invoke_1156(long param_1)

{
  ID IVar1;
  undefined8 uVar2;
  
  if (((*(byte *)(param_1 + 0x30) & 1) != 0) &&
     (IVar1 = objc_stub::length(*(ID *)(param_1 + 0x20)), IVar1 != 0)) {
    uVar2 = (*(code *)PTR__objc_retain_00124190)(*(undefined8 *)(param_1 + 0x28));
    _objc_sync_enter();
    objc_stub::removeObject_(_gDailyCompletedTasks,*(undefined8 *)(param_1 + 0x20));
    objc_stub::removeObject_(_gDailyFailedTasks,*(undefined8 *)(param_1 + 0x20));
    _saveDailyTaskCache();
    _objc_sync_exit(uVar2);
    (*(code *)PTR__objc_release_00124188)(uVar2);
  }
  objc_stub::executeNextVitalityTask(*(ID *)(param_1 + 0x28));
  return;
}

