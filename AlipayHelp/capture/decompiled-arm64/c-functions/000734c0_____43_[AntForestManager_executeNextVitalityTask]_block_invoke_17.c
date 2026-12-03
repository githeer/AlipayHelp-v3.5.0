
/* WARNING: Function: _objc_retainAutoreleasedReturnValue replaced with injection:
   _objc_retain_fixup */
/* WARNING: Function: _objc_retainAutoreleaseReturnValue replaced with injection: _objc_retain_fixup
    */
/* WARNING: Function: _objc_storeStrong replaced with injection: _objc_store_fixup */

void ___43__AntForestManager_executeNextVitalityTask__block_invoke_17(long param_1)

{
  undefined *puVar1;
  u_int32_t uVar2;
  ID IVar3;
  dispatch_time_t dVar4;
  ID self;
  undefined *local_78;
  undefined4 local_70;
  undefined4 local_6c;
  code *local_68;
  undefined *local_60;
  undefined8 local_58;
  undefined8 local_50;
  byte local_48;
  double local_40;
  long local_20;
  long local_18;
  
  local_20 = param_1;
  local_18 = param_1;
  objc_stub::receiveVitalityTaskAward_sceneCode_taskTitle_awardName_
            (*(ID *)(param_1 + 0x20),*(undefined8 *)(param_1 + 0x28),*(undefined8 *)(param_1 + 0x30)
             ,*(undefined8 *)(param_1 + 0x38),*(undefined8 *)(param_1 + 0x40));
  self = *(ID *)(param_1 + 0x20);
  IVar3 = NSString::stringWithFormat_((ID)PTR__OBJC_CLASS___NSString_001416d0,&cf__);
  objc_stub::recordStage_(self);
  (*(code *)PTR__objc_release_00124188)(IVar3);
  uVar2 = _arc4random_uniform(500);
  local_40 = (double)uVar2 / 1000.0 + 1.2;
  dVar4 = _dispatch_time(0,(long)(local_40 * 1000000000.0));
  puVar1 = PTR___dispatch_main_q_00124240;
  local_78 = PTR___NSConcreteStackBlock_00124210;
  local_70 = 0xc2000000;
  local_6c = 0;
  local_68 = ___43__AntForestManager_executeNextVitalityTask__block_invoke_18;
  local_60 = &___block_descriptor_49_e8_32s40s_e5_v8__0l;
  local_48 = *(byte *)(param_1 + 0x58) & 1;
  local_58 = (*(code *)PTR__objc_retain_00124190)(*(undefined8 *)(param_1 + 0x50));
  local_50 = (*(code *)PTR__objc_retain_00124190)(*(undefined8 *)(param_1 + 0x20));
  _dispatch_after(dVar4,puVar1,&local_78);
  (*(code *)PTR__objc_release_00124188)(puVar1);
  return;
}

