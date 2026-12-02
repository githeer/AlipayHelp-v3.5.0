
/* WARNING: Function: _objc_storeStrong replaced with injection: _objc_store_fixup */
/* WARNING: Function: _objc_retainAutoreleaseReturnValue replaced with injection: _objc_retain_fixup
    */
/* WARNING: Function: _objc_retainAutoreleasedReturnValue replaced with injection:
   _objc_retain_fixup */

void ___installEarnEnergyCollector_block_invoke(long param_1,ID param_2,long param_3)

{
  undefined *puVar1;
  ID IVar2;
  dispatch_time_t dVar3;
  undefined *local_58;
  undefined4 local_50;
  undefined4 local_4c;
  code *local_48;
  undefined *local_40;
  undefined8 local_38;
  long local_30;
  long local_28;
  ID local_20;
  long local_18;
  
  local_30 = param_1;
  local_28 = param_3;
  local_20 = param_2;
  local_18 = param_1;
  if ((param_3 != 0) || (IVar2 = objc_stub::isEqual_(param_2,&cf_installed), (IVar2 & 1) == 0)) {
    _objc_setAssociatedObject
              (*(undefined8 *)(param_1 + 0x20),_installEarnEnergyCollector_collectorKey,0,1);
    dVar3 = _dispatch_time(0,1000000000);
    puVar1 = PTR___dispatch_main_q_00124240;
    local_58 = PTR___NSConcreteStackBlock_00124210;
    local_50 = 0xc2000000;
    local_4c = 0;
    local_48 = ___installEarnEnergyCollector_block_invoke_2;
    local_40 = &___block_descriptor_40_e8_32s_e5_v8__0l;
    local_38 = (*(code *)PTR__objc_retain_00124190)(*(undefined8 *)(param_1 + 0x20));
    _dispatch_after(dVar3,puVar1,&local_58);
    (*(code *)PTR__objc_release_00124188)(puVar1);
  }
  return;
}

