
/* WARNING: Function: _objc_retainAutoreleasedReturnValue replaced with injection:
   _objc_retain_fixup */

void ___finishForestHomeStart_block_invoke(long param_1)

{
  bool bVar1;
  bool bVar2;
  ID IVar3;
  ID local_28;
  
  IVar3 = objc_stub::enableAutoCollect(*(ID *)(param_1 + 0x20));
  bVar1 = false;
  bVar2 = false;
  if ((IVar3 & 1) != 0) {
    IVar3 = objc_stub::isScanRunning(*(ID *)(param_1 + 0x20));
    bVar2 = false;
    if ((IVar3 & 1) == 0) {
      local_28 = objc_stub::jsBridge(*(ID *)(param_1 + 0x20));
      bVar1 = true;
      bVar2 = local_28 != 0;
    }
  }
  if (bVar1) {
    (*(code *)PTR__objc_release_00124188)(local_28);
  }
  if (bVar2) {
    objc_stub::autoCollectBubbles(*(ID *)(param_1 + 0x20));
  }
  return;
}

