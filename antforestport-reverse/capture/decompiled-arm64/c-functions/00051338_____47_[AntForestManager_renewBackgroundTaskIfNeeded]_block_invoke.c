
/* WARNING: Function: _objc_retainAutoreleasedReturnValue replaced with injection:
   _objc_retain_fixup */
/* WARNING: Function: _objc_loadWeakRetained replaced with injection: _objc_load_fixup */

void ___47__AntForestManager_renewBackgroundTaskIfNeeded__block_invoke(long param_1)

{
  ID IVar1;
  
  if ((_sBgTaskActive & 1) != 0) {
    IVar1 = UIApplication::sharedApplication((ID)PTR__OBJC_CLASS___UIApplication_00141890);
    UIApplication::endBackgroundTask_(IVar1,_sBgTaskId);
    (*(code *)PTR__objc_release_00124188)(IVar1);
    _sBgTaskActive = 0;
  }
  IVar1 = *(ID *)(param_1 + 0x20);
  objc_stub::recordStage_(IVar1,&cf_TSO_m__gbLzS0Rge3u_N);
  (*(code *)PTR__objc_release_00124188)(IVar1);
  return;
}

