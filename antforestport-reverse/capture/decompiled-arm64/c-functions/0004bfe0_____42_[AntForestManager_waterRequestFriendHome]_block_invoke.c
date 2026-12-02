
void ___42__AntForestManager_waterRequestFriendHome__block_invoke(long param_1)

{
  if ((((_waterRunning & 1) != 0) && (*(long *)(param_1 + 0x28) == _waterRequestToken)) &&
     ((_waterAwaitingHome & 1) != 0)) {
    if (_waterRetryCount == 0) {
      _waterRetryCount = _waterRetryCount + 1;
      objc_stub::waterRequestFriendHome(*(ID *)(param_1 + 0x20));
    }
    else {
      _waterRetryCount = _waterRetryCount + 1;
      objc_stub::waterFinishCurrentFriendWithStatus_(*(ID *)(param_1 + 0x20),&cf__YS_NuVSe_);
    }
  }
  return;
}

