
/* WARNING: Function: _objc_storeStrong replaced with injection: _objc_store_fixup */
/* Function Stack Size: 0x10 bytes */

void AntForestManager::startTakeLookContinuation(ID param_1,SEL param_2)

{
  bool bVar1;
  undefined8 uVar2;
  
  uVar2 = (*(code *)PTR__objc_retain_00124190)(param_1);
  _objc_sync_enter();
  bVar1 = (_takeLookRunning & 1) == 0;
  if (bVar1) {
    _takeLookRunning = 1;
    _takeLookWaitingForFriend = 0;
    _takeLookCurrentFriendId = 0;
    _takeLookRounds = 0;
    _takeLookPass = 1;
    _takeLookTotalRounds = 0;
    _takeLookRequestToken = _takeLookRequestToken + 1;
    objc_stub::removeAllObjects(_takeLookVisitedFriends);
  }
  _objc_sync_exit(uVar2);
  (*(code *)PTR__objc_release_00124188)(uVar2);
  if (bVar1) {
    recordStage_(param_1,0x12bc58);
    requestNextTakeLook(param_1);
  }
  return;
}

