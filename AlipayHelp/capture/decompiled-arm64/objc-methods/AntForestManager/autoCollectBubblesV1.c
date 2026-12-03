
/* WARNING: Function: _objc_retainAutoreleasedReturnValue replaced with injection:
   _objc_retain_fixup */
/* WARNING: Function: _objc_retainAutoreleaseReturnValue replaced with injection: _objc_retain_fixup
    */
/* WARNING: Function: _objc_storeStrong replaced with injection: _objc_store_fixup */
/* Function Stack Size: 0x10 bytes */

void AntForestManager::autoCollectBubblesV1(ID param_1,SEL param_2)

{
  undefined *puVar1;
  ID IVar2;
  dispatch_time_t dVar3;
  ID IVar4;
  undefined *local_58;
  undefined4 local_50;
  undefined4 local_4c;
  code *local_48;
  undefined *local_40;
  undefined8 local_38;
  SEL local_20;
  ID local_18;
  
  local_20 = param_2;
  local_18 = param_1;
  IVar2 = sharedInstance((ID)PTR_AntForestManager_001416e8);
  queryTotalRank(IVar2);
  (*(code *)PTR__objc_release_00124188)(IVar2);
  dVar3 = _dispatch_time(0,2000000000);
  puVar1 = PTR___dispatch_main_q_00124240;
  local_58 = PTR___NSConcreteStackBlock_00124210;
  local_50 = 0xc2000000;
  local_4c = 0;
  local_48 = ___40__AntForestManager_autoCollectBubblesV1__block_invoke;
  local_40 = &___block_descriptor_40_e8_32s_e5_v8__0l;
  local_38 = (*(code *)PTR__objc_retain_00124190)(local_18);
  _dispatch_after(dVar3,puVar1,&local_58);
  (*(code *)PTR__objc_release_00124188)(puVar1);
  IVar2 = local_18;
  IVar4 = objc_stub::failedTimes(local_18);
  objc_stub::setFailedTimes_(IVar2,(ulong)((int)IVar4 + 1));
  IVar2 = NSNotificationCenter::defaultCenter((ID)PTR__OBJC_CLASS___NSNotificationCenter_001417a8);
  NSNotificationCenter::postNotificationName_object_(IVar2,&cf_LogUpdated,0);
  (*(code *)PTR__objc_release_00124188)(IVar2);
  return;
}

