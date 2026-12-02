
/* WARNING: Function: _objc_storeStrong replaced with injection: _objc_store_fixup */
/* WARNING: Function: _objc_retainAutoreleasedReturnValue replaced with injection:
   _objc_retain_fixup */
/* WARNING: Function: _objc_retainAutoreleaseReturnValue replaced with injection: _objc_retain_fixup
    */
/* Function Stack Size: 0x20 bytes */

void AntForestManager::scanRankedFriends_cycle_
               (ID param_1,SEL param_2,ID param_3,unsigned_long_long param_4)

{
  undefined *puVar1;
  bool bVar2;
  ID IVar3;
  ID IVar4;
  dispatch_time_t dVar5;
  undefined *local_70;
  undefined4 local_68;
  undefined4 local_64;
  code *local_60;
  undefined *local_58;
  undefined8 local_50;
  unsigned_long_long local_48;
  byte local_39;
  ID local_38;
  unsigned_long_long local_30;
  ID local_28;
  SEL local_20;
  ID local_18;
  
  local_30 = param_4;
  local_28 = param_3;
  local_20 = param_2;
  local_18 = param_1;
  IVar3 = objc_stub::count(param_3);
  local_39 = 0;
  bVar2 = true;
  if (IVar3 != 0) {
    IVar3 = objc_stub::enableAutoCollect(local_18);
    bVar2 = true;
    if ((IVar3 & 1) != 0) {
      local_38 = objc_stub::jsBridge(local_18);
      local_39 = 1;
      bVar2 = local_38 == 0;
    }
  }
  if ((local_39 & 1) != 0) {
    (*(code *)PTR__objc_release_00124188)(local_38);
  }
  IVar3 = local_18;
  puVar1 = PTR__OBJC_CLASS___NSString_001416d0;
  if (bVar2) {
    objc_stub::recordStage_(local_18,&::cf_e);
    objc_stub::startTakeLookContinuation(local_18);
  }
  else {
    objc_stub::count(local_28);
    IVar4 = NSString::stringWithFormat_((ID)puVar1,&::cf_e);
    objc_stub::recordStage_(IVar3);
    (*(code *)PTR__objc_release_00124188)(IVar4);
    dVar5 = _dispatch_time(0,600000000);
    puVar1 = PTR___dispatch_main_q_00124240;
    local_70 = PTR___NSConcreteStackBlock_00124210;
    local_68 = 0xc2000000;
    local_64 = 0;
    local_60 = ___44__AntForestManager_scanRankedFriends_cycle___block_invoke;
    local_58 = &___block_descriptor_48_e8_32s_e5_v8__0l;
    local_50 = (*(code *)PTR__objc_retain_00124190)(local_18);
    local_48 = local_30;
    _dispatch_after(dVar5,puVar1,&local_70);
    (*(code *)PTR__objc_release_00124188)(puVar1);
  }
  return;
}

