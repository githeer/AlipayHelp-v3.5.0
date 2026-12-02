
/* WARNING: Function: _objc_retainAutoreleasedReturnValue replaced with injection:
   _objc_retain_fixup */

void ___48__AntForestManager_collectMaturedWaitingBubbles__block_invoke_3(long param_1)

{
  ID IVar1;
  ID IVar2;
  
  IVar2 = *(ID *)(param_1 + 0x20);
  IVar1 = objc_stub::myUserId(*(ID *)(param_1 + 0x28));
  IVar2 = objc_stub::isEqualToString_(IVar2);
  (*(code *)PTR__objc_release_00124188)(IVar1);
  if ((IVar2 & 1) == 0) {
    IVar1 = AntForestManager::sharedInstance((ID)PTR_AntForestManager_001416e8);
    AntForestManager::queryFriendsBubbles_(IVar1,*(ID *)(param_1 + 0x20));
    (*(code *)PTR__objc_release_00124188)(IVar1);
  }
  else {
    IVar1 = AntForestManager::sharedInstance((ID)PTR_AntForestManager_001416e8);
    AntForestManager::queryMyBubbles(IVar1);
    (*(code *)PTR__objc_release_00124188)(IVar1);
  }
  return;
}

