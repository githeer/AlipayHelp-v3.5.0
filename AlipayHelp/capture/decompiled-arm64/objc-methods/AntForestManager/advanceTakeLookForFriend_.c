
/* WARNING: Function: _objc_storeStrong replaced with injection: _objc_store_fixup */
/* WARNING: Function: _objc_retainAutoreleasedReturnValue replaced with injection:
   _objc_retain_fixup */
/* Function Stack Size: 0x18 bytes */

void AntForestManager::advanceTakeLookForFriend_(ID param_1,SEL param_2,ID param_3)

{
  undefined8 uVar1;
  ID IVar2;
  undefined8 extraout_d0;
  undefined *local_68;
  undefined4 local_60;
  undefined4 local_5c;
  code *local_58;
  undefined *local_50;
  undefined8 local_48;
  int local_2c;
  ID local_28;
  SEL local_20;
  ID local_18;
  
  local_28 = param_3;
  local_20 = param_2;
  local_18 = param_1;
  uVar1 = (*(code *)PTR__objc_retain_00124190)(param_1);
  _objc_sync_enter();
  if ((_takeLookRunning & 1) == 0) {
    local_2c = 1;
  }
  else {
    IVar2 = objc_stub::length(local_28);
    if ((IVar2 == 0) ||
       ((IVar2 = objc_stub::length(_takeLookCurrentFriendId), IVar2 != 0 &&
        (IVar2 = objc_stub::isEqualToString_(_takeLookCurrentFriendId,local_28), (IVar2 & 1) != 0)))
       ) {
      _takeLookCurrentFriendId = 0;
      _takeLookWaitingForFriend = 0;
      IVar2 = NSDate::date((ID)PTR__OBJC_CLASS___NSDate_00141768);
      NSDate::timeIntervalSince1970(IVar2);
      objc_stub::setLastScanStartTime_(local_18,extraout_d0);
      (*(code *)PTR__objc_release_00124188)(IVar2);
      local_2c = 0;
    }
    else {
      local_2c = 1;
    }
  }
  _objc_sync_exit(uVar1);
  (*(code *)PTR__objc_release_00124188)(uVar1);
  uVar1 = _globalSerialQueueCollect;
  if (local_2c == 0) {
    local_68 = PTR___NSConcreteStackBlock_00124210;
    local_60 = 0xc2000000;
    local_5c = 0;
    local_58 = ___45__AntForestManager_advanceTakeLookForFriend___block_invoke;
    local_50 = &___block_descriptor_40_e8_32s_e5_v8__0l;
    local_48 = (*(code *)PTR__objc_retain_00124190)(local_18);
    _dispatch_async(uVar1,&local_68);
  }
  return;
}

