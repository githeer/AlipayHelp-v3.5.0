
/* WARNING: Function: _objc_retainAutoreleasedReturnValue replaced with injection:
   _objc_retain_fixup */

void ___47__AntForestManager_reviveRefreshRewardIfNeeded__block_invoke(long param_1)

{
  bool bVar1;
  ID IVar2;
  
  IVar2 = objc_stub::enableSelfCollect(*(ID *)(param_1 + 0x20));
  bVar1 = false;
  if ((IVar2 & 1) != 0) {
    IVar2 = objc_stub::jsBridge(*(ID *)(param_1 + 0x20));
    bVar1 = IVar2 != 0;
    (*(code *)PTR__objc_release_00124188)(IVar2);
  }
  if (bVar1) {
    objc_stub::recordStage_(*(ID *)(param_1 + 0x20),&cf_Y_mVYRBl_gNu);
    objc_stub::queryMyBubbles(*(ID *)(param_1 + 0x20));
  }
  return;
}

