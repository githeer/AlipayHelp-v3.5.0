
/* WARNING: Function: _objc_retainAutoreleasedReturnValue replaced with injection:
   _objc_retain_fixup */
/* WARNING: Function: _objc_storeStrong replaced with injection: _objc_store_fixup */
/* Function Stack Size: 0x10 bytes */

void AntForestManager::collectManorChickenManure(ID param_1,SEL param_2)

{
  bool bVar1;
  undefined8 uVar2;
  ID IVar3;
  ID IVar4;
  double extraout_d0;
  
  bVar1 = enableAutoManor(param_1);
  if ((bVar1 & 1) != 0) {
    uVar2 = _getCurrentDateString();
    IVar3 = lastManorManureCollectDate(param_1);
    IVar4 = objc_stub::isEqualToString_(IVar3,uVar2);
    (*(code *)PTR__objc_release_00124188)(IVar3);
    if ((IVar4 & 1) == 0) {
      IVar3 = NSDate::date((ID)PTR__OBJC_CLASS___NSDate_00141768);
      NSDate::timeIntervalSince1970(IVar3);
      (*(code *)PTR__objc_release_00124188)(IVar3);
      if (15.0 <= extraout_d0 - _collectManorChickenManure_lastCollectTime) {
        _collectManorChickenManure_lastCollectTime = extraout_d0;
        executeManorScriptOnWebView_(param_1,0x12fe38);
      }
    }
  }
  return;
}

