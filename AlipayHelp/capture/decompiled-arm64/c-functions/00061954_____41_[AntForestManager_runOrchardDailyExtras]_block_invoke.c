
/* WARNING: Function: _objc_loadWeakRetained replaced with injection: _objc_load_fixup */
/* WARNING: Function: _objc_retainAutoreleasedReturnValue replaced with injection:
   _objc_retain_fixup */
/* WARNING: Function: _objc_storeStrong replaced with injection: _objc_store_fixup */

void ___41__AntForestManager_runOrchardDailyExtras__block_invoke(long param_1)

{
  undefined *puVar1;
  ID IVar2;
  ID IVar3;
  ID IVar4;
  
  IVar3 = *(ID *)(param_1 + 0x38);
  IVar2 = objc_stub::farmBridge(IVar3);
  (*(code *)PTR__objc_release_00124188)(IVar3);
  puVar1 = PTR__OBJC_CLASS___NSString_001416d0;
  if (IVar2 != 0) {
    IVar3 = NSDate::date((ID)PTR__OBJC_CLASS___NSDate_00141768);
    NSDate::timeIntervalSince1970(IVar3);
    NSString::stringWithFormat_((ID)puVar1,&cf__ld);
    (*(code *)PTR__objc_release_00124188)(IVar3);
    puVar1 = PTR__OBJC_CLASS___NSString_001416d0;
    IVar3 = AntForestManager::getNumberRandom_((ID)PTR_AntForestManager_001416e8,0xf);
    IVar4 = NSString::stringWithFormat_
                      ((ID)puVar1,
                       &
                       cf____handlerName___rpc___data____operationType___com_alipay_antorchard_extraInfoSet___showError__false__showLoading__false__headers____source___chInfo_ch_appcenter__chsub_9patch___ags_source___chInfo_ch_appcenter__chsub_9patch____requestData_____bizCode___fertilizerPacket___bizParam____action___queryCollectFertilizerPacket____requestType___NORMAL___sceneCode___ORCHARD___source___ch_appcenter__chsub_9patch___version___0_1_2411251623_29_____getResponse__true___callbackId___rpc_______fertpkg___
                      );
    (*(code *)PTR__objc_release_00124188)(IVar3);
    IVar3 = *(ID *)(param_1 + 0x38);
    objc_stub::safeFlushBridge_message_url_(IVar3,IVar2,IVar4,*(undefined8 *)(param_1 + 0x20));
    (*(code *)PTR__objc_release_00124188)(IVar3);
    objc_stub::setObject_forKey_
              (*(ID *)(param_1 + 0x28),*(undefined8 *)(param_1 + 0x30),&cf_orchardFertPacketDate);
    IVar3 = *(ID *)(param_1 + 0x38);
    objc_stub::recordStage_(IVar3,&cf_Q_W_SSeSf);
    (*(code *)PTR__objc_release_00124188)(IVar3);
  }
  return;
}

