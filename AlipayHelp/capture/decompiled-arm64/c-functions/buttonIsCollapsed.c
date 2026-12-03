
/* WARNING: Function: _objc_storeStrong replaced with injection: _objc_store_fixup */
/* WARNING: Function: _objc_retainAutoreleasedReturnValue replaced with injection:
   _objc_retain_fixup */

ulong _buttonIsCollapsed(undefined8 param_1)

{
  ID self;
  ID IVar1;
  
  self = _objc_getAssociatedObject(param_1,_AntForestButtonCollapsedKey);
  IVar1 = objc_stub::boolValue(self);
  (*(code *)PTR__objc_release_00124188)(self);
  return IVar1 & 0xffffffff;
}

