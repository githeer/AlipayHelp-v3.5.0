
/* WARNING: Function: _objc_storeStrong replaced with injection: _objc_store_fixup */
/* WARNING: Function: _objc_retainAutoreleasedReturnValue replaced with injection:
   _objc_retain_fixup */

void _installPatrolAutoPilot(undefined8 param_1)

{
  bool bVar1;
  undefined8 uVar2;
  ulong uVar3;
  ID IVar4;
  
  uVar2 = _urlFromController(param_1);
  uVar3 = _isNewPatrolURL(uVar2,param_1);
  if ((uVar3 & 1) != 0) {
    IVar4 = AntForestManager::sharedInstance((ID)PTR_AntForestManager_001416e8);
    bVar1 = AntForestManager::enableAutoPatrolNew(IVar4);
    (*(code *)PTR__objc_release_00124188)(IVar4);
    if ((bVar1 & 1) != 0) {
      _installMonopolyAutoPilot(param_1);
    }
  }
  return;
}

