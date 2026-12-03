
/* WARNING: Function: _objc_storeStrong replaced with injection: _objc_store_fixup */
/* WARNING: Function: _objc_retainAutoreleasedReturnValue replaced with injection:
   _objc_retain_fixup */
/* Function Stack Size: 0x18 bytes */

void AntForestManager::reviveStopWithReason_(ID param_1,SEL param_2,ID param_3)

{
  ID IVar1;
  
  _reviveRunning = 0;
  _reviveCurrentUserId = 0;
  _reviveRequestToken = _reviveRequestToken + 1;
  objc_stub::removeAllObjects(_reviveQueue);
  IVar1 = objc_stub::length(param_3);
  if (IVar1 != 0) {
    IVar1 = NSString::stringWithFormat_((ID)PTR__OBJC_CLASS___NSString_001416d0,&cf_Y_m);
    recordStage_(param_1,IVar1);
    (*(code *)PTR__objc_release_00124188)(IVar1);
  }
  reviveRefreshRewardIfNeeded(param_1);
  return;
}

