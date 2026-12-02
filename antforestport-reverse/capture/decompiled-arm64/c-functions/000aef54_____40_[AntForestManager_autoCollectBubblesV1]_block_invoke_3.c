
/* WARNING: Function: _objc_retainAutoreleasedReturnValue replaced with injection:
   _objc_retain_fixup */
/* WARNING: Function: _objc_storeStrong replaced with injection: _objc_store_fixup */

void ___40__AntForestManager_autoCollectBubblesV1__block_invoke_3(long param_1)

{
  ID IVar1;
  ID IVar2;
  
  IVar1 = objc_stub::count(*(ID *)(param_1 + 0x20));
  if (IVar1 != 0) {
    IVar1 = objc_stub::intArrToStr_(*(ID *)(param_1 + 0x28),*(undefined8 *)(param_1 + 0x30));
    IVar2 = objc_stub::componentsJoinedByString_(IVar1,&cf__);
    (*(code *)PTR__objc_release_00124188)(IVar1);
    _FileLog(&cf_uids___);
    IVar1 = AntForestManager::sharedInstance((ID)PTR_AntForestManager_001416e8);
    AntForestManager::queryRobFlag_(IVar1,IVar2);
    (*(code *)PTR__objc_release_00124188)(IVar1);
  }
  return;
}

