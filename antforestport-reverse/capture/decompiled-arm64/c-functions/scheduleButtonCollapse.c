
/* WARNING: Function: _objc_storeStrong replaced with injection: _objc_store_fixup */
/* WARNING: Function: _objc_retainAutoreleasedReturnValue replaced with injection:
   _objc_retain_fixup */
/* WARNING: Function: _objc_retainAutoreleaseReturnValue replaced with injection: _objc_retain_fixup
    */

void _scheduleButtonCollapse(undefined8 param_1)

{
  undefined *puVar1;
  ID IVar2;
  ID IVar3;
  dispatch_time_t dVar4;
  
  IVar2 = _objc_getAssociatedObject(param_1,_AntForestButtonCollapseTokenKey);
  IVar3 = objc_stub::integerValue(IVar2);
  (*(code *)PTR__objc_release_00124188)(IVar2);
  puVar1 = _AntForestButtonCollapseTokenKey;
  IVar2 = NSNumber::numberWithInteger_((ID)PTR__OBJC_CLASS___NSNumber_001417d0,IVar3 + 1);
  _objc_setAssociatedObject(param_1,puVar1,IVar2,1);
  (*(code *)PTR__objc_release_00124188)(IVar2);
  dVar4 = _dispatch_time(0,2000000000);
  puVar1 = PTR___dispatch_main_q_00124240;
  (*(code *)PTR__objc_retain_00124190)(param_1);
  _dispatch_after(dVar4,puVar1);
  (*(code *)PTR__objc_release_00124188)(puVar1);
  return;
}

