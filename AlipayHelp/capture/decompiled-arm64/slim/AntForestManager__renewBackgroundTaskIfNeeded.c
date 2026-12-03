void AntForestManager::renewBackgroundTaskIfNeeded(ID param_1,SEL param_2)
{
  local_20 = param_2;
  local_18 = param_1;
  local_28 = UIApplication::sharedApplication((ID)PTR__OBJC_CLASS___UIApplication_00141890);
  IVar1 = UIApplication::applicationState(local_28);
  if ((IVar1 == 2) &&
     (((_sBgTaskActive & 1) == 0 ||
      (objc_stub::backgroundTimeRemaining(local_28), extraout_d0 <= 30.0)))) {
    if ((_sBgTaskActive & 1) != 0) {
      objc_stub::endBackgroundTask_(local_28,_sBgTaskId);
    }
    IVar1 = local_28;
    local_60 = PTR___NSConcreteStackBlock_00124210;
    local_58 = 0xc2000000;
    local_50 = ___47__AntForestManager_renewBackgroundTaskIfNeeded__block_invoke;
    local_48 = &___block_descriptor_40_e8_32w_e5_v8__0l;
    _sBgTaskId = objc_stub::beginBackgroundTaskWithExpirationHandler_(IVar1,&local_60);
    IVar1 = local_18;
    self = PTR__OBJC_CLASS___NSString_001416d0;
    _sBgTaskActive = _sBgTaskId != *(ID *)PTR__UIBackgroundTaskInvalid_00124050;
    if ((bool)_sBgTaskActive) {
      objc_stub::backgroundTimeRemaining(local_28);
      IVar2 = NSString::stringWithFormat_((ID)self,&cf_TSO_m_3ugbLzSiRYO);
      objc_stub::recordStage_(IVar1);
    }
  }
  return;
}