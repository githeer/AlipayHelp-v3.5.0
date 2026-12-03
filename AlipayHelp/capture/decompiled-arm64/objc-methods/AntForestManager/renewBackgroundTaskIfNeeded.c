
/* WARNING: Function: _objc_retainAutoreleasedReturnValue replaced with injection:
   _objc_retain_fixup */
/* WARNING: Function: _objc_storeStrong replaced with injection: _objc_store_fixup */
/* Function Stack Size: 0x10 bytes */

void AntForestManager::renewBackgroundTaskIfNeeded(ID param_1,SEL param_2)

{
  undefined *self;
  ID IVar1;
  ID IVar2;
  double extraout_d0;
  undefined *local_60;
  undefined4 local_58;
  undefined4 local_54;
  code *local_50;
  undefined *local_48;
  undefined1 auStack_40 [8];
  undefined1 auStack_38 [16];
  ID local_28;
  SEL local_20;
  ID local_18;
  
  local_20 = param_2;
  local_18 = param_1;
  local_28 = UIApplication::sharedApplication((ID)PTR__OBJC_CLASS___UIApplication_00141890);
  IVar1 = UIApplication::applicationState(local_28);
  if ((IVar1 == 2) &&
     (((_sBgTaskActive & 1) == 0 ||
      (objc_stub::backgroundTimeRemaining(local_28), extraout_d0 <= 30.0)))) {
    if ((_sBgTaskActive & 1) != 0) {
      objc_stub::endBackgroundTask_(local_28,_sBgTaskId);
      _sBgTaskActive = 0;
    }
    _objc_initWeak(auStack_38,local_18);
    IVar1 = local_28;
    local_60 = PTR___NSConcreteStackBlock_00124210;
    local_58 = 0xc2000000;
    local_54 = 0;
    local_50 = ___47__AntForestManager_renewBackgroundTaskIfNeeded__block_invoke;
    local_48 = &___block_descriptor_40_e8_32w_e5_v8__0l;
    _objc_copyWeak(auStack_40,auStack_38);
    _sBgTaskId = objc_stub::beginBackgroundTaskWithExpirationHandler_(IVar1,&local_60);
    IVar1 = local_18;
    self = PTR__OBJC_CLASS___NSString_001416d0;
    _sBgTaskActive = _sBgTaskId != *(ID *)PTR__UIBackgroundTaskInvalid_00124050;
    if ((bool)_sBgTaskActive) {
      objc_stub::backgroundTimeRemaining(local_28);
      IVar2 = NSString::stringWithFormat_((ID)self,&cf_TSO_m_3ugbLzSiRYO);
      objc_stub::recordStage_(IVar1);
      (*(code *)PTR__objc_release_00124188)(IVar2);
    }
    _objc_destroyWeak(auStack_40);
    _objc_destroyWeak(auStack_38);
  }
  return;
}

