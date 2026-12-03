
/* WARNING: Function: _objc_storeStrong replaced with injection: _objc_store_fixup */
/* WARNING: Function: _objc_retainAutoreleasedReturnValue replaced with injection:
   _objc_retain_fixup */
/* WARNING: Function: _objc_retainAutoreleaseReturnValue replaced with injection: _objc_retain_fixup
    */
/* Function Stack Size: 0x18 bytes */

void AntForestManager::waterStopWithReason_(ID param_1,SEL param_2,ID param_3)

{
  undefined1 uVar1;
  undefined *puVar2;
  bool bVar3;
  ID IVar4;
  dispatch_time_t dVar5;
  undefined *local_68;
  undefined4 local_60;
  undefined4 local_5c;
  code *local_58;
  undefined *local_50;
  undefined8 local_48;
  undefined1 local_39;
  ID local_38;
  ID local_28;
  SEL local_20;
  ID local_18;
  
  if ((_waterRunning & 1) != 0) {
    _waterRunning = 0;
    _waterAwaitingTransfer = 0;
    _waterAwaitingLimit = 0;
    _waterAwaitingHome = 0;
    _waterRequestToken = _waterRequestToken + 1;
    local_28 = param_3;
    local_20 = param_2;
    local_18 = param_1;
    IVar4 = NSString::stringWithFormat_((ID)PTR__OBJC_CLASS___NSString_001416d0,&cf_Gm4l);
    recordStage_(param_1,IVar4);
    (*(code *)PTR__objc_release_00124188)(IVar4);
    _waterQueue = 0;
    _waterCurrentUserId = 0;
    _waterCurrentBizNo = 0;
    if ((_collectAfterLaunchWater & 1) != 0) {
      _collectAfterLaunchWater = 0;
      IVar4 = objc_stub::enableAutoCollect(local_18);
      local_39 = 0;
      bVar3 = true;
      uVar1 = (IVar4 & 1) != 0;
      if ((bool)uVar1) {
        local_38 = objc_stub::jsBridge(local_18);
        bVar3 = local_38 == 0;
        local_39 = uVar1;
        (*(code *)PTR__objc_release_00124188)(local_38);
        uVar1 = local_39;
      }
      local_39 = uVar1;
      if (!bVar3) {
        dVar5 = _dispatch_time(0,300000000);
        puVar2 = PTR___dispatch_main_q_00124240;
        local_68 = PTR___NSConcreteStackBlock_00124210;
        local_60 = 0xc2000000;
        local_5c = 0;
        local_58 = ___40__AntForestManager_waterStopWithReason___block_invoke;
        local_50 = &___block_descriptor_40_e8_32s_e5_v8__0l;
        local_48 = (*(code *)PTR__objc_retain_00124190)(local_18);
        _dispatch_after(dVar5,puVar2,&local_68);
        (*(code *)PTR__objc_release_00124188)(puVar2);
      }
    }
  }
  return;
}

