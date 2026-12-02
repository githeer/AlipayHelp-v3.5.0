void AntForestManager::selectOrchardSeed_(ID param_1,SEL param_2,ID param_3)
{
  IVar2 = objc_stub::length(param_3);
  if (IVar2 != 0) {
    IVar2 = farmBridge(param_1);
    if (IVar2 == 0) {
      local_80 = jsBridge(param_1);
      local_50 = local_80;
    }
    else {
      local_80 = IVar2;
    }
    if (IVar2 == 0) {
    }
    puVar1 = PTR__OBJC_CLASS___NSString_001416d0;
    if (IVar3 == 0) {
      recordStage_(param_1,0x12d218);
    }
    else {
      IVar2 = NSDate::date((ID)PTR__OBJC_CLASS___NSDate_00141768);
      NSDate::timeIntervalSince1970(IVar2);
      NSString::stringWithFormat_((ID)puVar1,&cf__ld);
      puVar1 = PTR__OBJC_CLASS___NSString_001416d0;
      IVar2 = getNumberRandom_((ID)PTR_AntForestManager_001416e8,0xf);
      IVar4 = NSString::stringWithFormat_
                        ((ID)puVar1,
                         &
                         cf____handlerName___rpc___data____operationType___com_alipay_antfarm_orchardSelectSeed___showError__false__showLoading__false__headers____source___chInfo_ch_appcenter__chsub_9patch___ags_source___chInfo_ch_appcenter__chsub_9patch____requestData_____supplyUpgrade__false__seedCode__________getResponse__true___callbackId___rpc_______seeds___
                        );
      IVar2 = effectiveUrlForBridge_(param_1,IVar3);
      safeFlushBridge_message_url_(param_1,IVar3,IVar4,IVar2);
    }
  }
  return;
}