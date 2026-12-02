
/* WARNING: Function: _objc_storeStrong replaced with injection: _objc_store_fixup */
/* WARNING: Function: _objc_retainAutoreleaseReturnValue replaced with injection: _objc_retain_fixup
    */
/* WARNING: Function: _objc_retainAutoreleasedReturnValue replaced with injection:
   _objc_retain_fixup */
/* Function Stack Size: 0x18 bytes */

void AntForestManager::executeRewardTaskScriptOnWebView_(ID param_1,SEL param_2,ID param_3)

{
  undefined *puVar1;
  ID IVar2;
  undefined *local_60;
  undefined4 local_58;
  undefined4 local_54;
  code *local_50;
  undefined *local_48;
  undefined8 local_40;
  undefined8 local_38;
  ID local_28;
  SEL local_20;
  ID local_18;
  
  local_28 = param_3;
  local_20 = param_2;
  local_18 = param_1;
  IVar2 = objc_stub::length(param_3);
  puVar1 = PTR___dispatch_main_q_00124240;
  if (IVar2 != 0) {
    local_60 = PTR___NSConcreteStackBlock_00124210;
    local_58 = 0xc2000000;
    local_54 = 0;
    local_50 = ___53__AntForestManager_executeRewardTaskScriptOnWebView___block_invoke;
    local_48 = &___block_descriptor_48_e8_32s40s_e5_v8__0l;
    local_40 = (*(code *)PTR__objc_retain_00124190)(local_18);
    local_38 = (*(code *)PTR__objc_retain_00124190)(local_28);
    _dispatch_async(puVar1,&local_60);
    (*(code *)PTR__objc_release_00124188)(puVar1);
  }
  return;
}

