
/* WARNING: Function: _objc_retainAutoreleasedReturnValue replaced with injection:
   _objc_retain_fixup */
/* WARNING: Function: _objc_retainAutoreleaseReturnValue replaced with injection: _objc_retain_fixup
    */
/* WARNING: Function: _objc_storeStrong replaced with injection: _objc_store_fixup */
/* Function Stack Size: 0x10 bytes */

void AntForestManager::reviveRefreshRewardIfNeeded(ID param_1,SEL param_2)

{
  undefined *puVar1;
  bool bVar2;
  bool bVar3;
  dispatch_time_t dVar4;
  undefined *local_58;
  undefined4 local_50;
  undefined4 local_4c;
  code *local_48;
  undefined *local_40;
  undefined8 local_38;
  byte local_29;
  ID local_28;
  SEL local_20;
  ID local_18;
  
  local_29 = 0;
  bVar2 = true;
  local_20 = param_2;
  local_18 = param_1;
  if ((_reviveRewardRefreshNeeded & 1) != 0) {
    bVar3 = enableSelfCollect(param_1);
    bVar2 = true;
    if ((bVar3 & 1) != 0) {
      local_28 = objc_stub::jsBridge(local_18);
      local_29 = 1;
      bVar2 = local_28 == 0;
    }
  }
  if ((local_29 & 1) != 0) {
    (*(code *)PTR__objc_release_00124188)(local_28);
  }
  if (!bVar2) {
    _reviveRewardRefreshNeeded = 0;
    dVar4 = _dispatch_time(0,1200000000);
    puVar1 = PTR___dispatch_main_q_00124240;
    local_58 = PTR___NSConcreteStackBlock_00124210;
    local_50 = 0xc2000000;
    local_4c = 0;
    local_48 = ___47__AntForestManager_reviveRefreshRewardIfNeeded__block_invoke;
    local_40 = &___block_descriptor_40_e8_32s_e5_v8__0l;
    local_38 = (*(code *)PTR__objc_retain_00124190)(local_18);
    _dispatch_after(dVar4,puVar1,&local_58);
    (*(code *)PTR__objc_release_00124188)(puVar1);
  }
  return;
}

