
/* WARNING: Function: _objc_retainAutoreleaseReturnValue replaced with injection: _objc_retain_fixup
    */
/* WARNING: Function: _objc_retainAutoreleasedReturnValue replaced with injection:
   _objc_retain_fixup */

void ___46__AntForestManager_ensureBackgroundPulseTimer__block_invoke_2(long param_1)

{
  undefined *puVar1;
  undefined *local_48;
  undefined4 local_40;
  undefined4 local_3c;
  code *local_38;
  undefined *local_30;
  undefined1 auStack_28 [8];
  long local_20;
  long local_18;
  
  puVar1 = PTR___dispatch_main_q_00124240;
  local_48 = PTR___NSConcreteStackBlock_00124210;
  local_40 = 0xc2000000;
  local_3c = 0;
  local_38 = ___46__AntForestManager_ensureBackgroundPulseTimer__block_invoke_3;
  local_30 = &___block_descriptor_40_e8_32w_e5_v8__0l;
  local_20 = param_1;
  local_18 = param_1;
  _objc_copyWeak(auStack_28,param_1 + 0x20);
  _dispatch_async(puVar1,&local_48);
  (*(code *)PTR__objc_release_00124188)(puVar1);
  _objc_destroyWeak(auStack_28);
  return;
}

