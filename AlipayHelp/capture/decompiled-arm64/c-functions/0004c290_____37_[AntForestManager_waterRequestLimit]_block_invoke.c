
void ___37__AntForestManager_waterRequestLimit__block_invoke(long param_1)

{
  if ((((_waterRunning & 1) != 0) && (*(long *)(param_1 + 0x28) == _waterRequestToken)) &&
     ((_waterAwaitingLimit & 1) != 0)) {
    if (_waterRetryCount == 0) {
      _waterRetryCount = _waterRetryCount + 1;
      objc_stub::waterRequestLimit(*(ID *)(param_1 + 0x20));
    }
    else {
      _waterRetryCount = _waterRetryCount + 1;
      objc_stub::waterFinishCurrentFriendWithStatus_(*(ID *)(param_1 + 0x20),&cf_Gm4lPVSe_);
    }
  }
  return;
}

