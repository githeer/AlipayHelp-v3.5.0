
/* WARNING: Function: _objc_storeStrong replaced with injection: _objc_store_fixup */
/* WARNING: Function: _objc_retainAutoreleaseReturnValue replaced with injection: _objc_retain_fixup
    */

undefined8 _AFXExtOrder(void)

{
  if (_AFXExtOrder_once + 1 != 0) {
    _dispatch_once(_AFXExtOrder_once + 1,&_AFXExtOrder_once,&___block_literal_global_140);
  }
  return _AFXExtOrder_order;
}

