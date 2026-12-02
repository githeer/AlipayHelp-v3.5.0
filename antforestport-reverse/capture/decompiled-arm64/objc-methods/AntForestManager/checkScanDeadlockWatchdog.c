
/* WARNING: Function: _objc_retainAutoreleasedReturnValue replaced with injection:
   _objc_retain_fixup */
/* WARNING: Function: _objc_storeStrong replaced with injection: _objc_store_fixup */
/* Function Stack Size: 0x10 bytes */

void AntForestManager::checkScanDeadlockWatchdog(ID param_1,SEL param_2)

{
  bool bVar1;
  ID self;
  double extraout_d0;
  double dVar2;
  
  bVar1 = isScanRunning(param_1);
  if ((bVar1 & 1) != 0) {
    self = NSDate::date((ID)PTR__OBJC_CLASS___NSDate_00141768);
    NSDate::timeIntervalSince1970(self);
    (*(code *)PTR__objc_release_00124188)(self);
    dVar2 = lastScanStartTime(param_1);
    if ((0.0 < dVar2) && (dVar2 = lastScanStartTime(param_1), 35.0 < extraout_d0 - dVar2)) {
      recordStage_(param_1,0x12b9f8);
      setIsScanRunning_(param_1,0);
      _takeLookRunning = 0;
      _takeLookWaitingForFriend = 0;
      _takeLookCurrentFriendId = 0;
      _selfPriorityPending = 0;
    }
  }
  return;
}

