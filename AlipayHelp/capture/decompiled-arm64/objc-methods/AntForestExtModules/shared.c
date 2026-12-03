
/* WARNING: Function: _objc_storeStrong replaced with injection: _objc_store_fixup */
/* WARNING: Function: _objc_retainAutoreleaseReturnValue replaced with injection: _objc_retain_fixup
    */
/* Function Stack Size: 0x10 bytes */

ID AntForestExtModules::shared(ID param_1,SEL param_2)

{
  if (_shared_once + 1 != 0) {
    _dispatch_once(_shared_once + 1,&_shared_once,&___block_literal_global);
  }
  return _shared_inst;
}

