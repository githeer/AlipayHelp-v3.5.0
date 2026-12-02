
/* WARNING: Function: _objc_storeStrong replaced with injection: _objc_store_fixup */
/* WARNING: Function: _objc_retainAutoreleaseReturnValue replaced with injection: _objc_retain_fixup
    */
/* WARNING: Function: _objc_retainAutoreleasedReturnValue replaced with injection:
   _objc_retain_fixup */

void ___33__AntForestManager_oceanSendNext__block_invoke(long param_1)

{
  undefined *puVar1;
  u_int32_t uVar2;
  dispatch_time_t dVar3;
  undefined *local_50;
  undefined4 local_48;
  undefined4 local_44;
  code *local_40;
  undefined *local_38;
  undefined8 local_30;
  double local_28;
  long local_20;
  long local_18;
  
  if (((_oceanRunning & 1) != 0) && (*(long *)(param_1 + 0x28) == _oceanRequestToken)) {
    _oceanRunning = 0;
    _oceanCurrentUserId = 0;
    local_20 = param_1;
    local_18 = param_1;
    uVar2 = _arc4random_uniform(500);
    local_28 = (double)uVar2 / 1000.0 + 0.5;
    dVar3 = _dispatch_time(0,(long)(local_28 * 1000000000.0));
    puVar1 = PTR___dispatch_main_q_00124240;
    local_50 = PTR___NSConcreteStackBlock_00124210;
    local_48 = 0xc2000000;
    local_44 = 0;
    local_40 = ___33__AntForestManager_oceanSendNext__block_invoke_2;
    local_38 = &___block_descriptor_40_e8_32s_e5_v8__0l;
    local_30 = (*(code *)PTR__objc_retain_00124190)(*(undefined8 *)(param_1 + 0x20));
    _dispatch_after(dVar3,puVar1,&local_50);
    (*(code *)PTR__objc_release_00124188)(puVar1);
  }
  return;
}

