
/* WARNING: Function: _objc_retainAutoreleaseReturnValue replaced with injection: _objc_retain_fixup
    */
/* WARNING: Function: _objc_retainAutoreleasedReturnValue replaced with injection:
   _objc_retain_fixup */
/* WARNING: Function: _objc_storeStrong replaced with injection: _objc_store_fixup */

void ___43__AntForestManager_executeNextVitalityTask__block_invoke_16(long param_1)

{
  undefined *puVar1;
  dispatch_time_t dVar2;
  undefined *local_a8;
  undefined4 local_a0;
  undefined4 local_9c;
  code *local_98;
  undefined *local_90;
  undefined8 local_88;
  undefined8 local_80;
  undefined8 local_78;
  undefined8 local_70;
  undefined8 local_68;
  undefined8 local_60;
  undefined8 local_58;
  byte local_50;
  long local_30;
  long local_28;
  
  local_30 = param_1;
  local_28 = param_1;
  objc_stub::finishVitalityTask_sceneCode_taskTitle_
            (*(ID *)(param_1 + 0x20),*(undefined8 *)(param_1 + 0x28),*(undefined8 *)(param_1 + 0x30)
             ,*(undefined8 *)(param_1 + 0x38));
  dVar2 = _dispatch_time(0,2200000000);
  puVar1 = PTR___dispatch_main_q_00124240;
  local_a8 = PTR___NSConcreteStackBlock_00124210;
  local_a0 = 0xc2000000;
  local_9c = 0;
  local_98 = ___43__AntForestManager_executeNextVitalityTask__block_invoke_17;
  local_90 = &___block_descriptor_89_e8_32s40s48s56s64s72s80s_e5_v8__0l;
  local_88 = (*(code *)PTR__objc_retain_00124190)(*(undefined8 *)(param_1 + 0x20));
  local_80 = (*(code *)PTR__objc_retain_00124190)(*(undefined8 *)(param_1 + 0x28));
  local_78 = (*(code *)PTR__objc_retain_00124190)(*(undefined8 *)(param_1 + 0x30));
  local_70 = (*(code *)PTR__objc_retain_00124190)(*(undefined8 *)(param_1 + 0x38));
  local_68 = (*(code *)PTR__objc_retain_00124190)(*(undefined8 *)(param_1 + 0x40));
  local_60 = (*(code *)PTR__objc_retain_00124190)(*(undefined8 *)(param_1 + 0x48));
  local_50 = *(byte *)(param_1 + 0x58) & 1;
  local_58 = (*(code *)PTR__objc_retain_00124190)(*(undefined8 *)(param_1 + 0x50));
  _dispatch_after(dVar2,puVar1,&local_a8);
  (*(code *)PTR__objc_release_00124188)(puVar1);
  return;
}

