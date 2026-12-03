
/* WARNING: Function: _objc_storeStrong replaced with injection: _objc_store_fixup */
/* WARNING: Function: _objc_retainAutoreleasedReturnValue replaced with injection:
   _objc_retain_fixup */
/* WARNING: Function: _objc_retainAutoreleaseReturnValue replaced with injection: _objc_retain_fixup
    */

void _finishForestHomeStart(long param_1,ID param_2)

{
  undefined *puVar1;
  bool bVar2;
  ID IVar3;
  dispatch_time_t dVar4;
  double extraout_d0;
  undefined *local_68;
  undefined4 local_60;
  undefined4 local_5c;
  code *local_58;
  undefined *local_50;
  undefined8 local_48;
  ID local_38;
  char local_29;
  long local_28;
  ID local_20;
  long local_18;
  
  local_29 = '\0';
  bVar2 = true;
  local_20 = param_2;
  local_18 = param_1;
  if ((param_1 != 0) && (bVar2 = true, param_2 != 0)) {
    local_28 = _objc_getAssociatedObject(param_1,_ForestHomeStartKey);
    local_29 = '\x01';
    bVar2 = local_28 == 0;
  }
  if (local_29 != '\0') {
    (*(code *)PTR__objc_release_00124188)(local_28);
  }
  if (!bVar2) {
    local_38 = AntForestManager::sharedInstance((ID)PTR_AntForestManager_001416e8);
    AntForestManager::setJsBridge_(local_38,local_20);
    _objc_setAssociatedObject(local_18,_ForestHomeStartKey,0,1);
    IVar3 = NSDate::date((ID)PTR__OBJC_CLASS___NSDate_00141768);
    NSDate::timeIntervalSince1970(IVar3);
    (*(code *)PTR__objc_release_00124188)(IVar3);
    if (30.0 < extraout_d0 - _finishForestHomeStart_sLastHomeBridgeLogTime) {
      _finishForestHomeStart_sLastHomeBridgeLogTime = extraout_d0;
      objc_stub::recordStage_(local_38,&cf_6eS);
    }
    _startSilentRewardContext(local_18);
    IVar3 = objc_stub::enableWaterOnLaunch(local_38);
    if ((IVar3 & 1) == 0) {
      IVar3 = objc_stub::enableAutoCollect(local_38);
      if ((IVar3 & 1) != 0) {
        IVar3 = objc_stub::isScanRunning(local_38);
        if ((IVar3 & 1) == 0) {
          objc_stub::recordStage_(local_38,&cf_e);
          dVar4 = _dispatch_time(0,3500000000);
          puVar1 = PTR___dispatch_main_q_00124240;
          local_68 = PTR___NSConcreteStackBlock_00124210;
          local_60 = 0xc2000000;
          local_5c = 0;
          local_58 = ___finishForestHomeStart_block_invoke;
          local_50 = &___block_descriptor_40_e8_32s_e5_v8__0l;
          local_48 = (*(code *)PTR__objc_retain_00124190)(local_38);
          _dispatch_after(dVar4,puVar1,&local_68);
          (*(code *)PTR__objc_release_00124188)(puVar1);
        }
        else {
          objc_stub::recordStage_(local_38,&cf_e);
        }
      }
    }
    else {
      objc_stub::startLaunchWateringThenCollect(local_38);
    }
  }
  return;
}

