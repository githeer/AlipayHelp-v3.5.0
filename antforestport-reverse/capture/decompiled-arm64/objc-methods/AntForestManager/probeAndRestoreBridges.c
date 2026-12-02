
/* WARNING: Function: _objc_retainAutoreleasedReturnValue replaced with injection:
   _objc_retain_fixup */
/* WARNING: Removing unreachable block (ram,0x0005d30c) */
/* WARNING: Removing unreachable block (ram,0x0005d2ec) */
/* Function Stack Size: 0x10 bytes */

void AntForestManager::probeAndRestoreBridges(ID param_1,SEL param_2)

{
  bool bVar1;
  ID IVar2;
  ID IVar3;
  
  if ((_probeAndRestoreBridges_sIsProbingBridges & 1) == 0) {
    _probeAndRestoreBridges_sIsProbingBridges = 1;
    IVar2 = bridgeProbeHandler(param_1);
    (*(code *)PTR__objc_release_00124188)();
    if (IVar2 != 0) {
      IVar2 = bridgeProbeHandler(param_1);
      (**(code **)(IVar2 + 0x10))();
      (*(code *)PTR__objc_release_00124188)(IVar2);
    }
    IVar2 = rewardTaskBridge(param_1);
    bVar1 = false;
    if (IVar2 == 0) {
      IVar3 = jsBridge(param_1);
      bVar1 = IVar3 != 0;
      (*(code *)PTR__objc_release_00124188)(IVar3);
    }
    (*(code *)PTR__objc_release_00124188)(IVar2);
    if (bVar1) {
      IVar2 = jsBridge(param_1);
      setRewardTaskBridge_(param_1,IVar2);
      (*(code *)PTR__objc_release_00124188)(IVar2);
    }
    _probeAndRestoreBridges_sIsProbingBridges = 0;
  }
  return;
}

