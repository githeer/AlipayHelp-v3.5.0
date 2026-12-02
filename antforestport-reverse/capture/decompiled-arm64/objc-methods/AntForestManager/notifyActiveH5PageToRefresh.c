
/* WARNING: Function: _objc_retainAutoreleaseReturnValue replaced with injection: _objc_retain_fixup
    */
/* WARNING: Function: _objc_retainAutoreleasedReturnValue replaced with injection:
   _objc_retain_fixup */
/* WARNING: Function: _objc_storeStrong replaced with injection: _objc_store_fixup */
/* Function Stack Size: 0x10 bytes */

void AntForestManager::notifyActiveH5PageToRefresh(ID param_1,SEL param_2)

{
  undefined *puVar1;
  
  puVar1 = PTR___dispatch_main_q_00124240;
  (*(code *)PTR__objc_retain_00124190)(param_1);
  _dispatch_async(puVar1);
  (*(code *)PTR__objc_release_00124188)(puVar1);
  return;
}

