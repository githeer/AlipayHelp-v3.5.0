void AntForestManager::noteRpcSent(ID param_1,SEL param_2)
{
  _objc_sync_enter();
  IVar2 = NSDate::date((ID)PTR__OBJC_CLASS___NSDate_00141768);
  NSDate::timeIntervalSince1970(IVar2);
  if (_noteRpcSent_windowStart <= 0.0) {
    _noteRpcSent_windowStart = extraout_d0;
    _noteRpcSent_lastReport = extraout_d0;
  }
  _noteRpcSent_windowCount = _noteRpcSent_windowCount + 1;
  _noteRpcSent_totalCount = _noteRpcSent_totalCount + 1;
  if (300.0 <= extraout_d0 - _noteRpcSent_lastReport) {
    IVar2 = sharedInstance((ID)PTR_AntForestManager_001416e8);
    IVar3 = NSString::stringWithFormat_((ID)PTR__OBJC_CLASS___NSString_001416d0,&cf__);
    recordStage_(IVar2,IVar3);
    _noteRpcSent_windowStart = extraout_d0;
    _noteRpcSent_lastReport = extraout_d0;
  }
  _objc_sync_exit(uVar1);
  return;
}