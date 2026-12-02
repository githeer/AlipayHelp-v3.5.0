
/* WARNING: Function: _objc_retainAutoreleasedReturnValue replaced with injection:
   _objc_retain_fixup */
/* WARNING: Restarted to delay deadcode elimination for space: ram */
/* Function Stack Size: 0x10 bytes */

void AntForestManager::waterStartNextFriend(ID param_1,SEL param_2)

{
  ulong uVar1;
  ID IVar2;
  ID IVar3;
  ID IVar4;
  long local_d0;
  uint local_94;
  
  uVar1 = _waterQueueIndex;
  if ((_waterRunning & 1) != 0) {
    IVar2 = objc_stub::count(_waterQueue);
    if (uVar1 < IVar2) {
      IVar3 = objc_stub::objectAtIndexedSubscript_(_waterQueue,_waterQueueIndex);
      IVar2 = _waterCurrentUserId;
      _waterCurrentUserId = IVar3;
      (*(code *)PTR__objc_release_00124188)(IVar2);
      IVar3 = objc_stub::length(_waterCurrentUserId);
      IVar2 = _waterCurrentUserId;
      local_94 = 1;
      if (IVar3 != 0) {
        IVar3 = myUserId(param_1);
        IVar2 = objc_stub::isEqualToString_(IVar2);
        local_94 = (uint)IVar2;
        (*(code *)PTR__objc_release_00124188)(IVar3);
      }
      if ((local_94 & 1) == 0) {
        IVar2 = _waterDailyCounts();
        IVar3 = objc_stub::objectForKeyedSubscript_(IVar2,_waterCurrentUserId);
        IVar4 = objc_stub::integerValue(IVar3);
        (*(code *)PTR__objc_release_00124188)(IVar3);
        (*(code *)PTR__objc_release_00124188)(IVar2);
        local_d0 = 3 - IVar4;
        if (local_d0 < 1) {
          local_d0 = 0;
        }
        if (local_d0 == 0) {
          waterFinishCurrentFriendWithStatus_(param_1,0x12b4b8);
        }
        else {
          _waterTargetCount = local_d0;
          _waterSucceededCount = 0;
          _waterRetryCount = 0;
          _waterTransferRetryCount = 0;
          waterRequestFriendHome(param_1);
        }
      }
      else {
        waterFinishCurrentFriendWithStatus_(param_1,0x12b498);
      }
    }
    else {
      IVar2 = NSString::stringWithFormat_((ID)PTR__OBJC_CLASS___NSString_001416d0,&::cf__);
      waterStopWithReason_(param_1,IVar2);
      (*(code *)PTR__objc_release_00124188)(IVar2);
    }
  }
  return;
}

