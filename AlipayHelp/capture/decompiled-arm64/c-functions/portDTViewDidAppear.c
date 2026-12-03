
/* WARNING: Function: _objc_storeStrong replaced with injection: _objc_store_fixup */
/* WARNING: Function: _objc_retainAutoreleasedReturnValue replaced with injection:
   _objc_retain_fixup */

void _portDTViewDidAppear(undefined8 param_1,undefined8 param_2,uint param_3)

{
  ID IVar1;
  ID IVar2;
  
  if (_originalDTViewDidAppear != (code *)0x0) {
    (*_originalDTViewDidAppear)(param_1,param_2,param_3 & 1);
  }
  _objc_opt_class(param_1);
  IVar1 = _NSStringFromClass();
  IVar2 = objc_stub::containsString_(IVar1,&cf_Launcher);
  if (((IVar2 & 1) != 0) ||
     (IVar1 = objc_stub::isEqualToString_(IVar1,&cf_DTViewController), (IVar1 & 1) != 0)) {
    _addLogButton(param_1,0);
  }
  return;
}

