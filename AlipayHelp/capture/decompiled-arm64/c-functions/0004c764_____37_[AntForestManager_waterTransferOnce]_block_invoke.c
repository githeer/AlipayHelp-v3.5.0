
/* WARNING: Function: _objc_retainAutoreleasedReturnValue replaced with injection:
   _objc_retain_fixup */

void ___37__AntForestManager_waterTransferOnce__block_invoke(long param_1)

{
  ID IVar1;
  ID self;
  
  if ((((_waterRunning & 1) != 0) && (*(long *)(param_1 + 0x28) == _waterRequestToken)) &&
     ((_waterAwaitingTransfer & 1) != 0)) {
    if (_waterTransferRetryCount == 0) {
      _waterAwaitingTransfer = 0;
      _waterRetryCount = 0;
      _waterTransferRetryCount = _waterTransferRetryCount + 1;
      objc_stub::recordStage_(*(ID *)(param_1 + 0x20),&cf_Gm4l);
      objc_stub::waterRequestFriendHome(*(ID *)(param_1 + 0x20));
    }
    else {
      self = *(ID *)(param_1 + 0x20);
      _waterTransferRetryCount = _waterTransferRetryCount + 1;
      IVar1 = NSString::stringWithFormat_((ID)PTR__OBJC_CLASS___NSString_001416d0,&cf___);
      objc_stub::waterFinishCurrentFriendWithStatus_(self);
      (*(code *)PTR__objc_release_00124188)(IVar1);
    }
  }
  return;
}

