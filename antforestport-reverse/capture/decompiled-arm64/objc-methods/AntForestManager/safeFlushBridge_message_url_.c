
/* WARNING: Function: _objc_storeStrong replaced with injection: _objc_store_fixup */
/* WARNING: Function: _objc_retainAutoreleaseReturnValue replaced with injection: _objc_retain_fixup
    */
/* WARNING: Function: _objc_retainAutoreleasedReturnValue replaced with injection:
   _objc_retain_fixup */
/* Function Stack Size: 0x28 bytes */

void AntForestManager::safeFlushBridge_message_url_
               (ID param_1,SEL param_2,ID param_3,ID param_4,ID param_5)

{
  undefined *puVar1;
  ID IVar2;
  ulong uVar3;
  undefined *local_78;
  undefined4 local_70;
  undefined4 local_6c;
  code *local_68;
  undefined *local_60;
  undefined8 local_58;
  undefined8 local_50;
  undefined8 local_48;
  ID local_38;
  ID local_30;
  ID local_28;
  SEL local_20;
  ID local_18;
  
  if ((param_3 != 0) &&
     (local_38 = param_5, local_30 = param_4, local_28 = param_3, local_20 = param_2,
     local_18 = param_1, IVar2 = objc_stub::length(param_4), IVar2 != 0)) {
    noteRpcSent((ID)PTR_AntForestManager_001416e8);
    IVar2 = NSThread::isMainThread((ID)PTR__OBJC_CLASS___NSThread_00141908);
    puVar1 = PTR___dispatch_main_q_00124240;
    if ((IVar2 & 1) == 0) {
      local_78 = PTR___NSConcreteStackBlock_00124210;
      local_70 = 0xc2000000;
      local_6c = 0;
      local_68 = ___48__AntForestManager_safeFlushBridge_message_url___block_invoke;
      local_60 = &___block_descriptor_56_e8_32s40s48s_e5_v8__0l;
      local_58 = (*(code *)PTR__objc_retain_00124190)(local_28);
      local_50 = (*(code *)PTR__objc_retain_00124190)(local_30);
      local_48 = (*(code *)PTR__objc_retain_00124190)(local_38);
      _dispatch_async(puVar1,&local_78);
      (*(code *)PTR__objc_release_00124188)(puVar1);
    }
    else {
      uVar3 = _objc_opt_respondsToSelector(local_28,PTR_s__doFlushMessageQueue_url__0013f460);
      if ((uVar3 & 1) != 0) {
        objc_stub::_doFlushMessageQueue_url_(local_28,local_30,local_38);
      }
    }
  }
  return;
}

