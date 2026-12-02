
/* WARNING: Function: _objc_retainAutoreleasedReturnValue replaced with injection:
   _objc_retain_fixup */
/* WARNING: Function: _objc_storeStrong replaced with injection: _objc_store_fixup */
/* Function Stack Size: 0x10 bytes */

void AntForestManager::doAwardCenter(ID param_1,SEL param_2)

{
  bool bVar1;
  ID IVar2;
  double extraout_d0;
  
  bVar1 = enableAutoFarmTasks(param_1);
  if ((bVar1 & 1) != 0) {
    IVar2 = NSDate::date((ID)PTR__OBJC_CLASS___NSDate_00141768);
    NSDate::timeIntervalSince1970(IVar2);
    (*(code *)PTR__objc_release_00124188)(IVar2);
    if (300.0 <= extraout_d0 - _doAwardCenter_lastAwardTime) {
      _doAwardCenter_lastAwardTime = extraout_d0;
      IVar2 = (*(code *)PTR__objc_retain_00124190)(&::cf__);
      executeFarmScriptOnWebView_(param_1,IVar2);
    }
  }
  return;
}

