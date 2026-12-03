
/* WARNING: Function: _objc_storeStrong replaced with injection: _objc_store_fixup */
/* WARNING: Function: _objc_retainAutoreleaseReturnValue replaced with injection: _objc_retain_fixup
    */
/* WARNING: Function: _objc_retainAutoreleasedReturnValue replaced with injection:
   _objc_retain_fixup */

void ___34__AntForestManager_sharedInstance__block_invoke_3(void)

{
  undefined *puVar1;
  dispatch_time_t dVar2;
  
  objc_stub::checkAndResetTodayEnergyIfNeeded(_afm);
  dVar2 = _dispatch_time(0,500000000);
  puVar1 = PTR___dispatch_main_q_00124240;
  _dispatch_after(dVar2,PTR___dispatch_main_q_00124240,&___block_literal_global_14);
  (*(code *)PTR__objc_release_00124188)(puVar1);
  return;
}

