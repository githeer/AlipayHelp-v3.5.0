
/* WARNING: Function: _objc_retainAutoreleasedReturnValue replaced with injection:
   _objc_retain_fixup */
/* WARNING: Function: _objc_storeStrong replaced with injection: _objc_store_fixup */

void ___34__AntForestManager_reviveSendNext__block_invoke(long param_1)

{
  ID IVar1;
  ID IVar2;
  
  if (((_reviveRunning & 1) != 0) && (*(long *)(param_1 + 0x30) == _reviveRequestToken)) {
    IVar1 = (*(code *)PTR__objc_retain_00124190)(_reviveCurrentUserId);
    IVar2 = objc_stub::length(IVar1);
    if (IVar2 != 0) {
      objc_stub::addObject_(_reviveQueuedIds,IVar1);
    }
    IVar2 = *(ID *)(param_1 + 0x20);
    IVar1 = NSString::stringWithFormat_((ID)PTR__OBJC_CLASS___NSString_001416d0,&cf_Y_m);
    objc_stub::recordStage_(IVar2);
    (*(code *)PTR__objc_release_00124188)(IVar1);
    _reviveRunning = 0;
    _reviveCurrentUserId = 0;
    _reviveRequestToken = _reviveRequestToken + 1;
    IVar1 = objc_stub::enableAutoRevive(*(ID *)(param_1 + 0x20));
    if (((IVar1 & 1) == 0) || (IVar1 = objc_stub::count(_reviveQueue), IVar1 == 0)) {
      objc_stub::reviveRefreshRewardIfNeeded(*(ID *)(param_1 + 0x20));
    }
    else {
      objc_stub::reviveSendNext(*(ID *)(param_1 + 0x20));
    }
  }
  return;
}

