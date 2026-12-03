
/* WARNING: Function: _objc_storeStrong replaced with injection: _objc_store_fixup */

void ___39__AntForestManager_requestNextTakeLook__block_invoke(long param_1)

{
  undefined8 uVar1;
  
  uVar1 = (*(code *)PTR__objc_retain_00124190)(*(undefined8 *)(param_1 + 0x20));
  _objc_sync_enter();
  if ((((_takeLookRunning & 1) != 0) && ((_takeLookWaitingForFriend & 1) != 0)) &&
     (*(long *)(*(long *)(*(long *)(param_1 + 0x28) + 8) + 0x18) == _takeLookRequestToken)) {
    _takeLookRunning = 0;
    _takeLookWaitingForFriend = 0;
    _takeLookCurrentFriendId = 0;
    objc_stub::setIsScanRunning_(*(ID *)(param_1 + 0x20),0);
    _selfPriorityPending = 0;
    objc_stub::recordStage_(*(ID *)(param_1 + 0x20),&cf__gnkbc_b);
  }
  _objc_sync_exit(uVar1);
  (*(code *)PTR__objc_release_00124188)(uVar1);
  return;
}

