
/* WARNING: Function: _objc_storeStrong replaced with injection: _objc_store_fixup */
/* WARNING: Function: _objc_retainAutoreleasedReturnValue replaced with injection:
   _objc_retain_fixup */
/* Function Stack Size: 0x18 bytes */

void AntForestManager::waterFinishCurrentFriendWithStatus_(ID param_1,SEL param_2,ID param_3)

{
  ID IVar1;
  
  waterDisplayNameForUser_(param_1,_waterCurrentUserId);
  IVar1 = objc_stub::length(param_3);
  if (IVar1 != 0) {
    IVar1 = NSString::stringWithFormat_((ID)PTR__OBJC_CLASS___NSString_001416d0,&cf_Gm4l);
    recordStage_(param_1,IVar1);
    (*(code *)PTR__objc_release_00124188)(IVar1);
  }
  _waterQueueIndex = _waterQueueIndex + 1;
  _waterCurrentUserId = 0;
  _waterCurrentBizNo = 0;
  _waterTargetCount = 0;
  _waterSucceededCount = 0;
  _waterRetryCount = 0;
  _waterAwaitingTransfer = 0;
  _waterAwaitingLimit = 0;
  _waterAwaitingHome = 0;
  _waterRequestToken = _waterRequestToken + 1;
  objc_stub::performSelector_withObject_afterDelay_
            (param_1,0x3ff8000000000000,PTR_s_waterStartNextFriend_00140f18,0);
  return;
}

