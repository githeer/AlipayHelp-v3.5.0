
/* WARNING: Function: _objc_storeStrong replaced with injection: _objc_store_fixup */
/* WARNING: Function: _objc_retainAutoreleasedReturnValue replaced with injection:
   _objc_retain_fixup */
/* Function Stack Size: 0x18 bytes */

void AntForestManager::oceanStopWithReason_(ID param_1,SEL param_2,ID param_3)

{
  ID IVar1;
  
  _oceanRunning = 0;
  _oceanCurrentUserId = 0;
  _oceanRequestToken = _oceanRequestToken + 1;
  objc_stub::removeAllObjects(_oceanQueue);
  IVar1 = objc_stub::length(param_3);
  if (IVar1 != 0) {
    IVar1 = NSString::stringWithFormat_((ID)PTR__OBJC_CLASS___NSString_001416d0,&cf__yGYwmm);
    recordStage_(param_1,IVar1);
    (*(code *)PTR__objc_release_00124188)(IVar1);
  }
  return;
}

