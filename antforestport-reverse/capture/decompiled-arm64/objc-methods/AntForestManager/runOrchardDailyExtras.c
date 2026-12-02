
/* WARNING: Function: _objc_retainAutoreleasedReturnValue replaced with injection:
   _objc_retain_fixup */
/* WARNING: Function: _objc_storeStrong replaced with injection: _objc_store_fixup */
/* WARNING: Function: _objc_retainAutoreleaseReturnValue replaced with injection: _objc_retain_fixup
    */
/* Function Stack Size: 0x10 bytes */

void AntForestManager::runOrchardDailyExtras(ID param_1,SEL param_2)

{
  undefined *puVar1;
  bool bVar2;
  ID IVar3;
  ID IVar4;
  dispatch_time_t dVar5;
  ID local_158;
  undefined *local_138;
  undefined4 local_130;
  undefined4 local_12c;
  code *local_128;
  undefined *local_120;
  undefined1 auStack_118 [8];
  undefined *local_110;
  undefined4 local_108;
  undefined4 local_104;
  code *local_100;
  undefined *local_f8;
  undefined8 local_f0;
  undefined8 local_e8;
  undefined8 local_e0;
  undefined1 auStack_d8 [8];
  undefined *local_d0;
  undefined4 local_c8;
  undefined4 local_c4;
  code *local_c0;
  undefined *local_b8;
  undefined8 local_b0;
  undefined8 local_a8;
  undefined8 local_a0;
  undefined1 auStack_98 [8];
  ID local_90;
  ID local_88;
  undefined1 auStack_70 [8];
  ID local_68;
  undefined8 local_60;
  byte local_51;
  ID local_50;
  undefined8 local_48;
  ID local_38;
  SEL local_30;
  ID local_28;
  
  local_30 = param_2;
  local_28 = param_1;
  bVar2 = enableAutoFarmTasks(param_1);
  if (((bVar2 & 1) != 0) && (local_38 = objc_stub::farmBridge(local_28), local_38 != 0)) {
    IVar3 = objc_stub::effectiveUrlForSceneCode_(local_28,&cf_ORCHARD);
    local_51 = 0;
    if (IVar3 == 0) {
      local_158 = objc_stub::effectiveUrlForBridge_(local_28,local_38);
      local_50 = local_158;
    }
    else {
      local_158 = IVar3;
    }
    local_51 = IVar3 == 0;
    local_48 = (*(code *)PTR__objc_retain_00124190)(local_158);
    if ((local_51 & 1) != 0) {
      (*(code *)PTR__objc_release_00124188)(local_50);
    }
    (*(code *)PTR__objc_release_00124188)(IVar3);
    local_60 = _getCurrentDateString();
    local_68 = NSUserDefaults::standardUserDefaults((ID)PTR__OBJC_CLASS___NSUserDefaults_001416c8);
    _objc_initWeak(auStack_70,local_28);
    IVar3 = objc_stub::stringForKey_(local_68,&cf_orchardSignDate);
    IVar4 = objc_stub::isEqualToString_(IVar3,local_60);
    (*(code *)PTR__objc_release_00124188)(IVar3);
    puVar1 = PTR__OBJC_CLASS___NSString_001416d0;
    if ((IVar4 & 1) == 0) {
      IVar3 = NSDate::date((ID)PTR__OBJC_CLASS___NSDate_00141768);
      NSDate::timeIntervalSince1970(IVar3);
      local_88 = NSString::stringWithFormat_((ID)puVar1,&cf__ld);
      (*(code *)PTR__objc_release_00124188)(IVar3);
      puVar1 = PTR__OBJC_CLASS___NSString_001416d0;
      IVar3 = getNumberRandom_((ID)PTR_AntForestManager_001416e8,0xf);
      local_90 = NSString::stringWithFormat_
                           ((ID)puVar1,
                            &
                            cf____handlerName___rpc___data____operationType___com_alipay_antfarm_orchardSign___showError__false__showLoading__false__headers____source___chInfo_ch_appcenter__chsub_9patch___ags_source___chInfo_ch_appcenter__chsub_9patch____requestData_____requestType___NORMAL___sceneCode___ORCHARD___signScene___ANTFARM_ORCHARD_SIGN_V2___source___ch_appcenter__chsub_9patch___version___0_1_2411251623_29_____getResponse__true___callbackId___rpc_______osign___
                           );
      (*(code *)PTR__objc_release_00124188)(IVar3);
      objc_stub::safeFlushBridge_message_url_(local_28,local_38,local_90,local_48);
      objc_stub::setObject_forKey_(local_68,local_60,&cf_orchardSignDate);
      objc_stub::recordStage_(local_28,&cf_Q_W_S__0RO);
      local_90 = 0;
      local_88 = 0;
    }
    IVar3 = objc_stub::stringForKey_(local_68,&cf_orchardFertPacketDate);
    IVar4 = objc_stub::isEqualToString_(IVar3,local_60);
    (*(code *)PTR__objc_release_00124188)(IVar3);
    if ((IVar4 & 1) == 0) {
      dVar5 = _dispatch_time(0,1500000000);
      puVar1 = PTR___dispatch_main_q_00124240;
      local_d0 = PTR___NSConcreteStackBlock_00124210;
      local_c8 = 0xc2000000;
      local_c4 = 0;
      local_c0 = ___41__AntForestManager_runOrchardDailyExtras__block_invoke;
      local_b8 = &___block_descriptor_64_e8_32s40s48s56w_e5_v8__0l;
      _objc_copyWeak(auStack_98,auStack_70);
      local_b0 = (*(code *)PTR__objc_retain_00124190)(local_48);
      local_a8 = (*(code *)PTR__objc_retain_00124190)(local_68);
      local_a0 = (*(code *)PTR__objc_retain_00124190)(local_60);
      _dispatch_after(dVar5,puVar1,&local_d0);
      (*(code *)PTR__objc_release_00124188)(puVar1);
      local_a0 = 0;
      local_a8 = 0;
      local_b0 = 0;
      _objc_destroyWeak(auStack_98);
    }
    IVar3 = objc_stub::stringForKey_(local_68,&cf_orchardDrawDate);
    IVar4 = objc_stub::isEqualToString_(IVar3,local_60);
    (*(code *)PTR__objc_release_00124188)(IVar3);
    if ((IVar4 & 1) == 0) {
      dVar5 = _dispatch_time(0,3000000000);
      puVar1 = PTR___dispatch_main_q_00124240;
      local_110 = PTR___NSConcreteStackBlock_00124210;
      local_108 = 0xc2000000;
      local_104 = 0;
      local_100 = ___41__AntForestManager_runOrchardDailyExtras__block_invoke_804;
      local_f8 = &___block_descriptor_64_e8_32s40s48s56w_e5_v8__0l;
      _objc_copyWeak(auStack_d8,auStack_70);
      local_f0 = (*(code *)PTR__objc_retain_00124190)(local_48);
      local_e8 = (*(code *)PTR__objc_retain_00124190)(local_68);
      local_e0 = (*(code *)PTR__objc_retain_00124190)(local_60);
      _dispatch_after(dVar5,puVar1,&local_110);
      (*(code *)PTR__objc_release_00124188)(puVar1);
      local_e0 = 0;
      local_e8 = 0;
      local_f0 = 0;
      _objc_destroyWeak(auStack_d8);
    }
    dVar5 = _dispatch_time(0,4500000000);
    puVar1 = PTR___dispatch_main_q_00124240;
    local_138 = PTR___NSConcreteStackBlock_00124210;
    local_130 = 0xc2000000;
    local_12c = 0;
    local_128 = ___41__AntForestManager_runOrchardDailyExtras__block_invoke_2;
    local_120 = &___block_descriptor_40_e8_32w_e5_v8__0l;
    _objc_copyWeak();
    _dispatch_after(dVar5,puVar1,&local_138);
    (*(code *)PTR__objc_release_00124188)(puVar1);
    _objc_destroyWeak(auStack_118);
    _objc_destroyWeak(auStack_70);
  }
  return;
}

