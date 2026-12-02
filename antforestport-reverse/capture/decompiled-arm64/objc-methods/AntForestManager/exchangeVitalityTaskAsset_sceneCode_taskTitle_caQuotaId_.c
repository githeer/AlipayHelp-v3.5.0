
/* WARNING: Function: _objc_storeStrong replaced with injection: _objc_store_fixup */
/* WARNING: Function: _objc_retainAutoreleasedReturnValue replaced with injection:
   _objc_retain_fixup */
/* Function Stack Size: 0x30 bytes */

void AntForestManager::exchangeVitalityTaskAsset_sceneCode_taskTitle_caQuotaId_
               (ID param_1,SEL param_2,ID param_3,ID param_4,ID param_5,ID param_6)

{
  undefined *puVar1;
  bool bVar2;
  ID IVar3;
  ID IVar4;
  ID IVar5;
  ID IVar6;
  cfstringStruct *local_f8;
  cfstringStruct *local_e0;
  
  IVar3 = rewardTaskBridge(param_1);
  bVar2 = false;
  if (IVar3 == 0) {
    IVar4 = jsBridge(param_1);
    bVar2 = IVar4 != 0;
    (*(code *)PTR__objc_release_00124188)(IVar4);
  }
  (*(code *)PTR__objc_release_00124188)(IVar3);
  if (bVar2) {
    IVar3 = jsBridge(param_1);
    setRewardTaskBridge_(param_1,IVar3);
    (*(code *)PTR__objc_release_00124188)(IVar3);
  }
  IVar3 = rewardTaskBridge(param_1);
  IVar4 = objc_stub::length(param_3);
  if ((IVar4 != 0) && (IVar3 != 0)) {
    IVar4 = objc_stub::length(param_6);
    if (IVar4 == 0) {
      local_e0 = &cf_ANT_FOREST_VITALITY_TO_LOTTERY;
    }
    else {
      local_e0 = (cfstringStruct *)param_6;
    }
    (*(code *)PTR__objc_retain_00124190)(local_e0);
    puVar1 = PTR__OBJC_CLASS___NSString_001416d0;
    IVar4 = NSDate::date((ID)PTR__OBJC_CLASS___NSDate_00141768);
    NSDate::timeIntervalSince1970(IVar4);
    NSString::stringWithFormat_((ID)puVar1,&cf__ld);
    (*(code *)PTR__objc_release_00124188)(IVar4);
    IVar4 = objc_stub::length(param_4);
    if (IVar4 == 0) {
      local_f8 = &cf_ANTFOREST_VITALITY_TASK;
    }
    else {
      local_f8 = (cfstringStruct *)param_4;
    }
    IVar4 = (*(code *)PTR__objc_retain_00124190)(local_f8);
    IVar4 = urlForSceneCode_bridge_(param_1,IVar4,IVar3);
    puVar1 = PTR__OBJC_CLASS___NSString_001416d0;
    IVar5 = getNumberRandom_((ID)PTR_AntForestManager_001416e8,0xf);
    IVar6 = NSString::stringWithFormat_
                      ((ID)puVar1,
                       &
                       cf____handlerName___rpc___data____operationType___alipay_antforest_forest_h5_exchangeVitality___showError__false__showLoading__false__headers____source___chInfo_ch_appcenter__chsub_9patch___ags_source___chInfo_ch_appcenter__chsub_9patch____requestData_____caQuotaId________exchangeType___LOTTERY_DRAW___exchangeCount__1__source___ANTFOREST___version___20241025_____getResponse__true___callbackId___rpc_________
                      );
    (*(code *)PTR__objc_release_00124188)(IVar5);
    objc_stub::_doFlushMessageQueue_url_(IVar3,IVar6,IVar4);
  }
  return;
}

