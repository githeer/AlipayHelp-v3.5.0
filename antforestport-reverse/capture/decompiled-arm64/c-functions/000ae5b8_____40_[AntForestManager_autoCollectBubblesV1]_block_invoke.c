
/* WARNING: Function: _objc_retainAutoreleasedReturnValue replaced with injection:
   _objc_retain_fixup */
/* WARNING: Function: _objc_retainAutoreleaseReturnValue replaced with injection: _objc_retain_fixup
    */
/* WARNING: Function: _objc_storeStrong replaced with injection: _objc_store_fixup */

void ___40__AntForestManager_autoCollectBubblesV1__block_invoke(long param_1)

{
  undefined *puVar1;
  ID IVar2;
  ID IVar3;
  ID IVar4;
  dispatch_time_t dVar5;
  
  IVar2 = AntForestManager::sharedInstance((ID)PTR_AntForestManager_001416e8);
  IVar3 = AntForestManager::friendsRank(IVar2);
  IVar4 = objc_stub::allKeys(IVar3);
  (*(code *)PTR__objc_release_00124188)(IVar3);
  (*(code *)PTR__objc_release_00124188)(IVar2);
  IVar2 = objc_stub::intArrToStr_(*(ID *)(param_1 + 0x20),IVar4);
  IVar3 = objc_stub::componentsJoinedByString_(IVar2,&cf__);
  (*(code *)PTR__objc_release_00124188)(IVar2);
  IVar2 = AntForestManager::sharedInstance((ID)PTR_AntForestManager_001416e8);
  AntForestManager::queryAccount_(IVar2,IVar3);
  (*(code *)PTR__objc_release_00124188)(IVar2);
  dVar5 = _dispatch_time(0,1000000000);
  puVar1 = PTR___dispatch_main_q_00124240;
  (*(code *)PTR__objc_retain_00124190)(IVar4);
  (*(code *)PTR__objc_retain_00124190)(*(undefined8 *)(param_1 + 0x20));
  _dispatch_after(dVar5,puVar1);
  (*(code *)PTR__objc_release_00124188)(puVar1);
  return;
}

