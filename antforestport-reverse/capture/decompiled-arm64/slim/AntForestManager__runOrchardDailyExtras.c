void AntForestManager::runOrchardDailyExtras(ID param_1,SEL param_2)
{
  dispatch_time_t dVar5;
  local_30 = param_2;
  local_28 = param_1;
  bVar2 = enableAutoFarmTasks(param_1);
  if (((bVar2 & 1) != 0) && (local_38 = objc_stub::farmBridge(local_28), local_38 != 0)) {
    IVar3 = objc_stub::effectiveUrlForSceneCode_(local_28,&cf_ORCHARD);
    if (IVar3 == 0) {
      local_158 = objc_stub::effectiveUrlForBridge_(local_28,local_38);
      local_50 = local_158;
    }
    else {
      local_158 = IVar3;
    }
    local_51 = IVar3 == 0;
    if ((local_51 & 1) != 0) {
    }
    local_60 = _getCurrentDateString();
    local_68 = NSUserDefaults::standardUserDefaults((ID)PTR__OBJC_CLASS___NSUserDefaults_001416c8);
    IVar3 = objc_stub::stringForKey_(local_68,&cf_orchardSignDate);
    IVar4 = objc_stub::isEqualToString_(IVar3,local_60);
    puVar1 = PTR__OBJC_CLASS___NSString_001416d0;
    if ((IVar4 & 1) == 0) {
      IVar3 = NSDate::date((ID)PTR__OBJC_CLASS___NSDate_00141768);
      NSDate::timeIntervalSince1970(IVar3);
      local_88 = NSString::stringWithFormat_((ID)puVar1,&cf__ld);
      puVar1 = PTR__OBJC_CLASS___NSString_001416d0;
      IVar3 = getNumberRandom_((ID)PTR_AntForestManager_001416e8,0xf);
      local_90 = NSString::stringWithFormat_
                           ((ID)puVar1,
                            &
                            cf____handlerName___rpc___data____operationType___com_alipay_antfarm_orchardSign___showError__false__showLoading__false__headers____source___chInfo_ch_appcenter__chsub_9patch___ags_source___chInfo_ch_appcenter__chsub_9patch____requestData_____requestType___NORMAL___sceneCode___ORCHARD___signScene___ANTFARM_ORCHARD_SIGN_V2___source___ch_appcenter__chsub_9patch___version___0_1_2411251623_29_____getResponse__true___callbackId___rpc_______osign___
                           );
      objc_stub::safeFlushBridge_message_url_(local_28,local_38,local_90,local_48);
      objc_stub::setObject_forKey_(local_68,local_60,&cf_orchardSignDate);
      objc_stub::recordStage_(local_28,&cf_Q_W_S__0RO);
    }
    IVar3 = objc_stub::stringForKey_(local_68,&cf_orchardFertPacketDate);
    IVar4 = objc_stub::isEqualToString_(IVar3,local_60);
    if ((IVar4 & 1) == 0) {
      dVar5 = _dispatch_time(0,1500000000);
      puVar1 = PTR___dispatch_main_q_00124240;
      local_d0 = PTR___NSConcreteStackBlock_00124210;
      local_c8 = 0xc2000000;
      local_c0 = ___41__AntForestManager_runOrchardDailyExtras__block_invoke;
      local_b8 = &___block_descriptor_64_e8_32s40s48s56w_e5_v8__0l;
      _dispatch_after(dVar5,puVar1,&local_d0);
    }
    IVar3 = objc_stub::stringForKey_(local_68,&cf_orchardDrawDate);
    IVar4 = objc_stub::isEqualToString_(IVar3,local_60);
    if ((IVar4 & 1) == 0) {
      dVar5 = _dispatch_time(0,3000000000);
      puVar1 = PTR___dispatch_main_q_00124240;
      local_110 = PTR___NSConcreteStackBlock_00124210;
      local_108 = 0xc2000000;
      local_100 = ___41__AntForestManager_runOrchardDailyExtras__block_invoke_804;
      local_f8 = &___block_descriptor_64_e8_32s40s48s56w_e5_v8__0l;
      _dispatch_after(dVar5,puVar1,&local_110);
    }
    dVar5 = _dispatch_time(0,4500000000);
    puVar1 = PTR___dispatch_main_q_00124240;
    local_138 = PTR___NSConcreteStackBlock_00124210;
    local_130 = 0xc2000000;
    local_128 = ___41__AntForestManager_runOrchardDailyExtras__block_invoke_2;
    local_120 = &___block_descriptor_40_e8_32w_e5_v8__0l;
    _dispatch_after(dVar5,puVar1,&local_138);
  }
  return;
}