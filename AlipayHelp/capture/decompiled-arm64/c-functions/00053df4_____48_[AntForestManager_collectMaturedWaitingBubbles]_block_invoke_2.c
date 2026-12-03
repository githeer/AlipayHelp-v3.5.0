
/* WARNING: Function: _objc_retainAutoreleasedReturnValue replaced with injection:
   _objc_retain_fixup */

void ___48__AntForestManager_collectMaturedWaitingBubbles__block_invoke_2(long param_1)

{
  ID IVar1;
  
  IVar1 = AntForestManager::sharedInstance((ID)PTR_AntForestManager_001416e8);
  AntForestManager::collectBubbles_bubblesId_(IVar1,*(ID *)(param_1 + 0x20),*(ID *)(param_1 + 0x28))
  ;
  (*(code *)PTR__objc_release_00124188)(IVar1);
  return;
}

