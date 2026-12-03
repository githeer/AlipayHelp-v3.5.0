
/* WARNING: Function: _objc_storeStrong replaced with injection: _objc_store_fixup */
/* WARNING: Function: _objc_retainAutoreleasedReturnValue replaced with injection:
   _objc_retain_fixup */
/* WARNING: Function: _objc_retainAutoreleaseReturnValue replaced with injection: _objc_retain_fixup
    */
/* Function Stack Size: 0x18 bytes */

bool AntForestManager::consumeTakeLookFriend_(ID param_1,SEL param_2,ID param_3)

{
  undefined *puVar1;
  undefined8 uVar2;
  ID IVar3;
  ID IVar4;
  dispatch_time_t dVar5;
  undefined *local_c0;
  undefined4 local_b8;
  undefined4 local_b4;
  code *local_b0;
  undefined *local_a8;
  undefined8 local_a0;
  undefined8 local_98;
  long local_90;
  long local_88;
  undefined *local_80;
  undefined4 local_78;
  undefined4 local_74;
  code *local_70;
  undefined *local_68;
  undefined8 local_60;
  undefined4 local_44;
  ID local_40;
  SEL local_38;
  ID local_30;
  byte local_21;
  
  local_40 = param_3;
  local_38 = param_2;
  local_30 = param_1;
  uVar2 = (*(code *)PTR__objc_retain_00124190)(param_1);
  _objc_sync_enter();
  if (((_takeLookRunning & 1) == 0) || ((_takeLookWaitingForFriend & 1) == 0)) {
    local_21 = 1;
  }
  else {
    _takeLookWaitingForFriend = 0;
    IVar3 = objc_stub::containsObject_(_takeLookVisitedFriends,local_40);
    if ((IVar3 & 1) == 0) {
      objc_stub::addObject_(_takeLookVisitedFriends,local_40);
      IVar3 = local_30;
      _takeLookCurrentFriendId = local_40;
      IVar4 = NSString::stringWithFormat_((ID)PTR__OBJC_CLASS___NSString_001416d0,&::cf_e);
      objc_stub::recordStage_(IVar3);
      (*(code *)PTR__objc_release_00124188)(IVar4);
      local_88 = _takeLookRequestToken;
      dVar5 = _dispatch_time(0,3500000000);
      puVar1 = PTR___dispatch_main_q_00124240;
      local_c0 = PTR___NSConcreteStackBlock_00124210;
      local_b8 = 0xc2000000;
      local_b4 = 0;
      local_b0 = ___42__AntForestManager_consumeTakeLookFriend___block_invoke_2;
      local_a8 = &___block_descriptor_56_e8_32s40s_e5_v8__0l;
      local_a0 = (*(code *)PTR__objc_retain_00124190)(local_30);
      local_98 = (*(code *)PTR__objc_retain_00124190)(local_40);
      local_90 = local_88;
      _dispatch_after(dVar5,puVar1,&local_c0);
      (*(code *)PTR__objc_release_00124188)(puVar1);
      local_21 = 1;
      local_98 = 0;
      local_a0 = 0;
    }
    else if ((_takeLookPass == 0) && (_takeLookTotalRounds < 0xc)) {
      _takeLookPass = 1;
      _takeLookRounds = 0;
      _takeLookCurrentFriendId = 0;
      _takeLookRequestToken = _takeLookRequestToken + 1;
      objc_stub::removeAllObjects(_takeLookVisitedFriends);
      IVar3 = local_30;
      IVar4 = NSString::stringWithFormat_((ID)PTR__OBJC_CLASS___NSString_001416d0,&::cf_e);
      objc_stub::recordStage_(IVar3);
      (*(code *)PTR__objc_release_00124188)(IVar4);
      dVar5 = _dispatch_time(0,500000000);
      puVar1 = PTR___dispatch_main_q_00124240;
      local_80 = PTR___NSConcreteStackBlock_00124210;
      local_78 = 0xc2000000;
      local_74 = 0;
      local_70 = ___42__AntForestManager_consumeTakeLookFriend___block_invoke;
      local_68 = &___block_descriptor_40_e8_32s_e5_v8__0l;
      local_60 = (*(code *)PTR__objc_retain_00124190)(local_30);
      _dispatch_after(dVar5,puVar1,&local_80);
      (*(code *)PTR__objc_release_00124188)(puVar1);
      local_21 = 0;
      local_60 = 0;
    }
    else {
      _takeLookRunning = 0;
      _takeLookWaitingForFriend = 0;
      _takeLookCurrentFriendId = 0;
      objc_stub::setIsScanRunning_(local_30,0);
      _selfPriorityPending = 0;
      objc_stub::recordStage_(local_30,&cf__gnkbc_b);
      local_21 = 0;
    }
  }
  local_44 = 1;
  _objc_sync_exit(uVar2);
  (*(code *)PTR__objc_release_00124188)(uVar2);
  return local_21 & 1;
}

