
/* WARNING: Function: _objc_retainAutoreleasedReturnValue replaced with injection:
   _objc_retain_fixup */
/* WARNING: Function: _objc_storeStrong replaced with injection: _objc_store_fixup */
/* WARNING: Function: _objc_retainAutoreleaseReturnValue replaced with injection: _objc_retain_fixup
    */
/* Function Stack Size: 0x10 bytes */

void AntForestManager::requestNextTakeLook(ID param_1,SEL param_2)

{
  cfstringStruct *pcVar1;
  undefined *puVar2;
  bool bVar3;
  undefined8 uVar4;
  ID IVar5;
  ID IVar6;
  dispatch_time_t dVar7;
  undefined *local_b0;
  undefined4 local_a8;
  undefined4 local_a4;
  code *local_a0;
  undefined *local_98;
  undefined8 local_90;
  undefined8 *local_88;
  int local_7c;
  undefined8 local_78;
  byte local_69;
  ID local_68;
  undefined8 local_50;
  undefined8 *local_48;
  undefined4 local_40;
  undefined4 local_3c;
  undefined8 local_38;
  SEL local_30;
  ID local_28;
  
  local_48 = &local_50;
  local_50 = 0;
  local_40 = 0x20000000;
  local_3c = 0x20;
  local_38 = 0;
  local_30 = param_2;
  local_28 = param_1;
  uVar4 = (*(code *)PTR__objc_retain_00124190)(param_1);
  _objc_sync_enter();
  local_69 = 0;
  bVar3 = true;
  if ((_takeLookRunning & 1) != 0) {
    IVar5 = objc_stub::enableAutoCollect(local_28);
    bVar3 = true;
    if ((IVar5 & 1) != 0) {
      local_68 = objc_stub::jsBridge(local_28);
      local_69 = 1;
      bVar3 = true;
      if (local_68 != 0) {
        bVar3 = 0xb < _takeLookTotalRounds;
      }
    }
  }
  if ((local_69 & 1) != 0) {
    (*(code *)PTR__objc_release_00124188)(local_68);
  }
  if (bVar3) {
    pcVar1 = &cf_0R_hQNP;
    if (_takeLookTotalRounds < 0xc) {
      pcVar1 = &cf_NR__PbkbehcNS_u;
    }
    local_78 = (*(code *)PTR__objc_retain_00124190)(pcVar1);
    _takeLookRunning = 0;
    _takeLookWaitingForFriend = 0;
    _takeLookCurrentFriendId = 0;
    objc_stub::setIsScanRunning_(local_28,0);
    IVar5 = local_28;
    _selfPriorityPending = 0;
    IVar6 = NSString::stringWithFormat_((ID)PTR__OBJC_CLASS___NSString_001416d0,&cf__gnkbc__g_);
    objc_stub::recordStage_(IVar5);
    (*(code *)PTR__objc_release_00124188)(IVar6);
    local_7c = 1;
    local_78 = 0;
  }
  else {
    _takeLookRounds = _takeLookRounds + 1;
    _takeLookTotalRounds = _takeLookTotalRounds + 1;
    _takeLookWaitingForFriend = 1;
    _takeLookCurrentFriendId = 0;
    _takeLookRequestToken = _takeLookRequestToken + 1;
    local_48[3] = _takeLookRequestToken;
    local_7c = 0;
  }
  _objc_sync_exit(uVar4);
  (*(code *)PTR__objc_release_00124188)(uVar4);
  if (local_7c == 0) {
    objc_stub::takeLook(local_28);
    dVar7 = _dispatch_time(0,4000000000);
    puVar2 = PTR___dispatch_main_q_00124240;
    local_b0 = PTR___NSConcreteStackBlock_00124210;
    local_a8 = 0xc2000000;
    local_a4 = 0;
    local_a0 = ___39__AntForestManager_requestNextTakeLook__block_invoke;
    local_98 = &___block_descriptor_48_e8_32s40r_e5_v8__0l;
    local_90 = (*(code *)PTR__objc_retain_00124190)(local_28);
    local_88 = &local_50;
    _dispatch_after(dVar7,puVar2,&local_b0);
    (*(code *)PTR__objc_release_00124188)(puVar2);
    local_90 = 0;
    local_7c = 0;
  }
  __Block_object_dispose(&local_50,8);
  return;
}

