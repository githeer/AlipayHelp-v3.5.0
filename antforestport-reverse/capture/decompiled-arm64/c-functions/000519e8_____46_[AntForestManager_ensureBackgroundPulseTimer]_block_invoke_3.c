
/* WARNING: Function: _objc_loadWeakRetained replaced with injection: _objc_load_fixup */

void ___46__AntForestManager_ensureBackgroundPulseTimer__block_invoke_3(long param_1)

{
  ID IVar1;
  
  IVar1 = *(ID *)(param_1 + 0x20);
  objc_stub::renewBackgroundTaskIfNeeded(IVar1);
  (*(code *)PTR__objc_release_00124188)(IVar1);
  IVar1 = *(ID *)(param_1 + 0x20);
  objc_stub::checkScheduledCollect(IVar1);
  (*(code *)PTR__objc_release_00124188)(IVar1);
  IVar1 = *(ID *)(param_1 + 0x20);
  objc_stub::checkScanDeadlockWatchdog(IVar1);
  (*(code *)PTR__objc_release_00124188)(IVar1);
  return;
}

