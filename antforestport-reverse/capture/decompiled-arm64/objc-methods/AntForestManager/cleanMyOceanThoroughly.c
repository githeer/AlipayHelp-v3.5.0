
/* WARNING: Function: _objc_retainAutoreleasedReturnValue replaced with injection:
   _objc_retain_fixup */
/* Function Stack Size: 0x10 bytes */

void AntForestManager::cleanMyOceanThoroughly(ID param_1,SEL param_2)

{
  bool bVar1;
  bool bVar2;
  bool bVar3;
  bool bVar4;
  ulong uVar5;
  ID local_38;
  ID local_28;
  
  uVar5 = _isWithinTaskActiveHours();
  if ((uVar5 & 1) != 0) {
    bVar4 = enableCleanOcean(param_1);
    bVar2 = false;
    bVar1 = false;
    bVar3 = true;
    if ((bVar4 & 1) != 0) {
      local_28 = jsBridge(param_1);
      bVar2 = true;
      bVar3 = false;
      bVar1 = local_28 == 0;
      if (bVar1) {
        local_38 = oceanBridge(param_1);
        bVar3 = local_38 == 0;
      }
    }
    if (bVar1) {
      (*(code *)PTR__objc_release_00124188)(local_38);
    }
    if (bVar2) {
      (*(code *)PTR__objc_release_00124188)(local_28);
    }
    if (!bVar3) {
      _myOceanCleanCount = 0;
      cleanMyOcean(param_1);
    }
  }
  return;
}

