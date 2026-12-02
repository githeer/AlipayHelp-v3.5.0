
/* WARNING: Function: _objc_storeStrong replaced with injection: _objc_store_fixup */
/* WARNING: Function: _objc_retainAutoreleaseReturnValue replaced with injection: _objc_retain_fixup
    */
/* Function Stack Size: 0x10 bytes */

ID AntForestManager::sharedLock(ID param_1,SEL param_2)

{
  if (_sharedLock_onceToken + 1 != 0) {
    _dispatch_once(_sharedLock_onceToken + 1,&_sharedLock_onceToken,&___block_literal_global_354);
  }
  return _sharedLock_sharedLock;
}

