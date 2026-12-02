
void ___43__AntForestManager_executeNextVitalityTask__block_invoke_12(long param_1)

{
  undefined8 uVar1;
  ID IVar2;
  
  uVar1 = (*(code *)PTR__objc_retain_00124190)(*(undefined8 *)(param_1 + 0x20));
  _objc_sync_enter();
  if ((_vitalityTaskRunning & 1) == 0) {
    IVar2 = objc_stub::count(_vitalityTaskQueue);
    if (IVar2 != 0) {
      objc_stub::executeNextVitalityTask(*(ID *)(param_1 + 0x20));
    }
  }
  _objc_sync_exit(uVar1);
  (*(code *)PTR__objc_release_00124188)(uVar1);
  return;
}

