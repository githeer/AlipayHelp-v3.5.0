
/* WARNING: Function: _objc_retainAutoreleasedReturnValue replaced with injection:
   _objc_retain_fixup */
/* Function Stack Size: 0x10 bytes */

void AntForestManager::startLaunchWateringThenCollect(ID param_1,SEL param_2)

{
  bool bVar1;
  ID self;
  ID IVar2;
  
  bVar1 = enableAutoCollect(param_1);
  if ((_waterLaunchAttempted & 1) == 0) {
    _waterLaunchAttempted = 1;
    if ((_waterRunning & 1) == 0) {
      self = waterFriendIds(param_1);
      IVar2 = objc_stub::count(self);
      (*(code *)PTR__objc_release_00124188)(self);
      if (IVar2 == 0) {
        recordStage_(param_1,0x12b578);
        if ((bVar1 & 1) != 0) {
          autoCollectBubbles(param_1);
        }
      }
      else {
        _collectAfterLaunchWater = (byte)bVar1 & 1;
        startWateringSelectedFriendsWithReason_(param_1,0x12b598);
      }
    }
    else {
      recordStage_(param_1,0x12b558);
      if ((bVar1 & 1) != 0) {
        autoCollectBubbles(param_1);
      }
    }
  }
  else if ((bVar1 & 1) != 0) {
    autoCollectBubbles(param_1);
  }
  return;
}

