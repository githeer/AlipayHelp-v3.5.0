
/* WARNING: Function: _objc_retainAutoreleasedReturnValue replaced with injection:
   _objc_retain_fixup */
/* WARNING: Function: _objc_storeStrong replaced with injection: _objc_store_fixup */
/* WARNING: Removing unreachable block (ram,0x00039b44) */
/* WARNING: Removing unreachable block (ram,0x00039b24) */

void _probeAndRestoreForestBridge(void)

{
  bool bVar1;
  uint uVar2;
  ID IVar3;
  ID IVar4;
  ID IVar5;
  long lVar6;
  long lVar7;
  ID IVar8;
  uint local_1d8;
  uint local_1d4;
  ID local_1b8;
  long local_128;
  uint local_ec;
  bool local_b9;
  ID local_b8;
  long local_68;
  
  if ((_probeAndRestoreForestBridge_sIsProbingForestBridge & 1) == 0) {
    _probeAndRestoreForestBridge_sIsProbingForestBridge = 1;
    IVar3 = AntForestManager::sharedInstance((ID)PTR_AntForestManager_001416e8);
    IVar4 = AntForestManager::jsBridge(IVar3);
    local_ec = 0;
    if (IVar4 != 0) {
      IVar5 = AntForestManager::jsBridge(IVar3);
      local_ec = _isForestBridgeAlive();
      local_ec = local_ec ^ 1;
      (*(code *)PTR__objc_release_00124188)(IVar5);
    }
    (*(code *)PTR__objc_release_00124188)(IVar4);
    if ((local_ec & 1) != 0) {
      AntForestManager::setJsBridge_(IVar3,0);
      AntForestManager::recordStage_(IVar3,0x128cd8);
    }
    lVar6 = _findAnyForestController();
    if (lVar6 != 0) {
      lVar7 = _forestBridgeFromController(lVar6);
      if (lVar7 == 0) {
        local_128 = _rewardBridgeFromController(lVar6);
        local_68 = local_128;
      }
      else {
        local_128 = lVar7;
      }
      IVar4 = (*(code *)PTR__objc_retain_00124190)(local_128);
      if (lVar7 == 0) {
        (*(code *)PTR__objc_release_00124188)(local_68);
      }
      (*(code *)PTR__objc_release_00124188)(lVar7);
      bVar1 = false;
      if (IVar4 != 0) {
        IVar5 = AntForestManager::jsBridge(IVar3);
        bVar1 = IVar5 == 0;
        (*(code *)PTR__objc_release_00124188)(IVar5);
      }
      if (bVar1) {
        AntForestManager::setJsBridge_(IVar3,IVar4);
        AntForestManager::recordStage_(IVar3,0x128cf8);
      }
      IVar4 = AntForestManager::rewardTaskBridge(IVar3);
      bVar1 = false;
      if (IVar4 != 0) {
        IVar5 = AntForestManager::rewardTaskBridge(IVar3);
        IVar8 = AntForestManager::jsBridge(IVar3);
        bVar1 = IVar5 != IVar8;
        (*(code *)PTR__objc_release_00124188)(IVar8);
        (*(code *)PTR__objc_release_00124188)(IVar5);
      }
      (*(code *)PTR__objc_release_00124188)(IVar4);
      if (bVar1) {
        IVar4 = AntForestManager::rewardTaskBridge(IVar3);
        IVar5 = AntForestManager::effectiveUrlForBridge_(IVar3,IVar4);
        (*(code *)PTR__objc_release_00124188)(IVar4);
        IVar4 = objc_stub::length(IVar5);
        if (IVar4 == 0) {
          local_1b8 = 0;
        }
        else {
          local_1b8 = NSURL::URLWithString_((ID)PTR__OBJC_CLASS___NSURL_00141888,IVar5);
          local_b8 = local_1b8;
        }
        local_b9 = IVar4 != 0;
        lVar7 = (*(code *)PTR__objc_retain_00124190)(local_1b8);
        if (local_b9) {
          (*(code *)PTR__objc_release_00124188)(local_b8);
        }
        IVar4 = AntForestManager::rewardTaskBridge(IVar3);
        uVar2 = _isForestBridgeAlive();
        local_1d4 = 1;
        if ((uVar2 & 1) != 0) {
          local_1d8 = 0;
          if (lVar7 != 0) {
            local_1d8 = _isPkOrChallengeURL(lVar7);
          }
          local_1d4 = local_1d8;
        }
        (*(code *)PTR__objc_release_00124188)(IVar4);
        if ((local_1d4 & 1) != 0) {
          IVar4 = AntForestManager::jsBridge(IVar3);
          AntForestManager::setRewardTaskBridge_(IVar3,IVar4);
          (*(code *)PTR__objc_release_00124188)(IVar4);
        }
      }
      IVar4 = AntForestManager::rewardTaskBridge(IVar3);
      bVar1 = false;
      if (IVar4 == 0) {
        IVar5 = AntForestManager::jsBridge(IVar3);
        bVar1 = IVar5 != 0;
        (*(code *)PTR__objc_release_00124188)(IVar5);
      }
      (*(code *)PTR__objc_release_00124188)(IVar4);
      if (bVar1) {
        IVar4 = AntForestManager::jsBridge(IVar3);
        AntForestManager::setRewardTaskBridge_(IVar3,IVar4);
        (*(code *)PTR__objc_release_00124188)(IVar4);
      }
      IVar3 = AntForestManager::rewardTaskBridge(IVar3);
      (*(code *)PTR__objc_release_00124188)();
      if (IVar3 == 0) {
        _startSilentRewardContext(lVar6);
      }
    }
    _probeAndRestoreForestBridge_sIsProbingForestBridge = 0;
  }
  return;
}

