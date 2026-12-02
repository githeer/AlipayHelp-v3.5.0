
/* WARNING: Function: _objc_retainAutoreleasedReturnValue replaced with injection:
   _objc_retain_fixup */
/* WARNING: Function: _objc_storeStrong replaced with injection: _objc_store_fixup */
/* WARNING: Restarted to delay deadcode elimination for space: ram */
/* Function Stack Size: 0x14 bytes */

void AntForestManager::queryFarmTaskListWithForce_(ID param_1,SEL param_2,bool param_3)

{
  bool bVar1;
  undefined *self;
  bool bVar2;
  ulong uVar3;
  ID self_00;
  ID IVar4;
  ID IVar5;
  ID IVar6;
  double extraout_d0;
  double dVar7;
  ID local_c0;
  ID local_80;
  
  uVar3 = _isWithinTaskActiveHours();
  if ((((uVar3 & 1) != 0) && (bVar2 = enableAutoFarmTasks(param_1), (bVar2 & 1) != 0)) &&
     (self_00 = farmBridge(param_1), self_00 != 0)) {
    _initDailyTaskCache();
    IVar4 = NSDate::date((ID)PTR__OBJC_CLASS___NSDate_00141768);
    NSDate::timeIntervalSince1970(IVar4);
    (*(code *)PTR__objc_release_00124188)(IVar4);
    dVar7 = 1.0;
    if ((param_3 & 1) == 0) {
      dVar7 = 6.0;
    }
    if (dVar7 <= extraout_d0 - _queryFarmTaskListWithForce__lastQueryFarmTime) {
      _queryFarmTaskListWithForce__lastQueryFarmTime = extraout_d0;
      NSString::stringWithFormat_((ID)PTR__OBJC_CLASS___NSString_001416d0,&cf__ld);
      getNumberRandom_((ID)PTR_AntForestManager_001416e8,0xf);
      local_c0 = effectiveUrlForBridge_(param_1,self_00);
      bVar1 = local_c0 == 0;
      if (bVar1) {
        local_c0 = effectiveUrlForSceneCode_(param_1,0x12c898);
        local_80 = local_c0;
      }
      IVar4 = (*(code *)PTR__objc_retain_00124190)(local_c0);
      if (bVar1) {
        (*(code *)PTR__objc_release_00124188)(local_80);
      }
      IVar5 = NSString::stringWithFormat_
                        ((ID)PTR__OBJC_CLASS___NSString_001416d0,
                         &
                         cf____handlerName___rpc___data____operationType___com_alipay_antieptask_listTaskopengreen___showError__false__showLoading__false__headers____source___chInfo_ch_appcenter__chsub_9patch___ags_source___chInfo_ch_appcenter__chsub_9patch____requestData_____sceneCode___ANTFARM_ORCHARD_TASK_V2___source___BABA_FARM___requestType___RPC_____getResponse__true___callbackId___rpc_________
                        );
      objc_stub::_doFlushMessageQueue_url_(self_00,IVar5,IVar4);
      self = PTR__OBJC_CLASS___NSString_001416d0;
      IVar5 = getNumberRandom_((ID)PTR_AntForestManager_001416e8,0xf);
      IVar6 = NSString::stringWithFormat_
                        ((ID)self,&
                                  cf____handlerName___rpc___data____operationType___com_alipay_antfarm_orchardListTask___showError__false__showLoading__false__headers____source___chInfo_ch_appcenter__chsub_9patch___ags_source___chInfo_ch_appcenter__chsub_9patch____requestData_____plantHiddenMMC___false___requestType___NORMAL___sceneCode___ORCHARD___source___ch_appcenter__chsub_9patch___version___0_1_2411251623_29_____getResponse__true___callbackId___rpc_______otl___
                        );
      (*(code *)PTR__objc_release_00124188)(IVar5);
      safeFlushBridge_message_url_(param_1,self_00,IVar6,IVar4);
      runOrchardDailyExtras(param_1);
      openFarmTaskPanelOnWebView(param_1);
      claimAllVisibleFarmRewardsOnWebView(param_1);
      doOrchardChangeSeed(param_1);
      doTreasureBox(param_1);
      doAwardCenter(param_1);
    }
  }
  return;
}

