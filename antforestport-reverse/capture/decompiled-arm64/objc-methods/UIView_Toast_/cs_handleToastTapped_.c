
/* WARNING: Function: _objc_storeStrong replaced with injection: _objc_store_fixup */
/* WARNING: Function: _objc_retainAutoreleasedReturnValue replaced with injection:
   _objc_retain_fixup */

void __UIView_Toast__cs_handleToastTapped__(ID param_1,undefined8 param_2,ID param_3)

{
  ID IVar1;
  ID self;
  
  IVar1 = objc_stub::view(param_3);
  self = _objc_getAssociatedObject(IVar1,&_CSToastTimerKey);
  objc_stub::invalidate(self);
  objc_stub::cs_hideToast_fromTap_(param_1,IVar1,1);
  return;
}

