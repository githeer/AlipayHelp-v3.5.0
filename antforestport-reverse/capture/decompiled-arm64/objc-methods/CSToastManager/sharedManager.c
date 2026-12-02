
/* WARNING: Function: _objc_storeStrong replaced with injection: _objc_store_fixup */
/* WARNING: Function: _objc_retainAutoreleaseReturnValue replaced with injection: _objc_retain_fixup
    */
/* Function Stack Size: 0x10 bytes */

ID CSToastManager::sharedManager(ID param_1,SEL param_2)

{
  undefined *local_58;
  undefined4 local_50;
  undefined4 local_4c;
  code *local_48;
  undefined *local_40;
  ID local_38;
  SEL local_30;
  ID local_28;
  undefined **local_20;
  undefined8 *local_18;
  
  local_20 = &local_58;
  local_58 = PTR___NSConcreteStackBlock_00124210;
  local_50 = 0xc0000000;
  local_4c = 0;
  local_48 = ___31__CSToastManager_sharedManager__block_invoke;
  local_40 = &___block_descriptor_40_e5_v8__0l;
  local_18 = &_sharedManager_oncePredicate;
  if (_sharedManager_oncePredicate + 1 != 0) {
    local_38 = param_1;
    local_30 = param_2;
    local_28 = param_1;
    _dispatch_once(_sharedManager_oncePredicate + 1,&_sharedManager_oncePredicate,local_20);
  }
  return _sharedManager__sharedManager;
}

