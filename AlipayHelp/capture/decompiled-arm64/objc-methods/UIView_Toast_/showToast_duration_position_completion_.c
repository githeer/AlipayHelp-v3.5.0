
/* WARNING: Function: _objc_storeStrong replaced with injection: _objc_store_fixup */
/* WARNING: Function: _objc_retainBlock replaced with injection: _objc_retain_fixup */
/* WARNING: Function: _objc_retainAutoreleasedReturnValue replaced with injection:
   _objc_retain_fixup */

void __UIView_Toast__showToast_duration_position_completion__
               (undefined8 param_1,ID param_2,undefined8 param_3,long param_4,undefined8 param_5,
               undefined8 param_6)

{
  bool bVar1;
  ID IVar2;
  ID IVar3;
  
  if (param_4 != 0) {
    _objc_setAssociatedObject(param_4,&_CSToastCompletionKey,param_6,1);
    (*(code *)PTR__objc_release_00124188)(param_6);
    IVar2 = objc_stub::isQueueEnabled((ID)PTR_CSToastManager_00141978);
    bVar1 = false;
    if ((IVar2 & 1) != 0) {
      IVar2 = objc_stub::cs_activeToasts(param_2);
      IVar3 = objc_stub::count(IVar2);
      bVar1 = IVar3 != 0;
      (*(code *)PTR__objc_release_00124188)(IVar2);
    }
    if (bVar1) {
      IVar2 = NSNumber::numberWithDouble_((ID)PTR__OBJC_CLASS___NSNumber_001417d0,param_1);
      _objc_setAssociatedObject(param_4,&_CSToastDurationKey);
      (*(code *)PTR__objc_release_00124188)(IVar2);
      _objc_setAssociatedObject(param_4,&_CSToastPositionKey,param_5,1);
      IVar2 = objc_stub::cs_toastQueue(param_2);
      objc_stub::addObject_(IVar2,param_4);
      (*(code *)PTR__objc_release_00124188)(IVar2);
    }
    else {
      objc_stub::cs_showToast_duration_position_(param_2,param_1,param_4,param_5);
    }
  }
  return;
}

