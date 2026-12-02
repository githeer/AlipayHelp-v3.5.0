
/* WARNING: Function: _objc_retainAutoreleasedReturnValue replaced with injection:
   _objc_retain_fixup */
/* WARNING: Function: _objc_storeStrong replaced with injection: _objc_store_fixup */
/* WARNING: Restarted to delay deadcode elimination for space: ram */
/* Function Stack Size: 0x14 bytes */

void AntForestManager::queryLotteryTaskListWithForce_(ID param_1,SEL param_2,bool param_3)

{
  bool bVar1;
  bool bVar2;
  undefined *puVar3;
  bool bVar4;
  ulong uVar5;
  ID IVar6;
  ID self;
  undefined8 uVar7;
  undefined8 uVar8;
  ID IVar9;
  double extraout_d0;
  ID local_118;
  ID local_108;
  ID local_d8;
  ID local_c8;
  ID local_98;
  ID local_80;
  ID local_58;
  ID local_48;
  
  uVar5 = _isWithinTaskActiveHours();
  if (((uVar5 & 1) != 0) && (bVar4 = enableAutoRewardTasks(param_1), (bVar4 & 1) != 0)) {
    IVar6 = lotteryBridge(param_1);
    bVar2 = false;
    bVar1 = false;
    if (IVar6 == 0) {
      local_48 = rewardTaskBridge(param_1);
      bVar2 = true;
      bVar1 = local_48 == 0;
      if (bVar1) {
        local_d8 = jsBridge(param_1);
        local_58 = local_d8;
      }
      else {
        local_d8 = local_48;
      }
      local_c8 = local_d8;
    }
    else {
      local_c8 = IVar6;
    }
    self = (*(code *)PTR__objc_retain_00124190)(local_c8);
    if (bVar1) {
      (*(code *)PTR__objc_release_00124188)(local_58);
    }
    if (bVar2) {
      (*(code *)PTR__objc_release_00124188)(local_48);
    }
    (*(code *)PTR__objc_release_00124188)(IVar6);
    if (self == 0) {
      recordStage_(param_1,0x12c758);
    }
    else {
      _initDailyTaskCache();
      IVar6 = NSDate::date((ID)PTR__OBJC_CLASS___NSDate_00141768);
      NSDate::timeIntervalSince1970(IVar6);
      (*(code *)PTR__objc_release_00124188)(IVar6);
      if (((param_3 & 1) != 0) ||
         (2.0 <= extraout_d0 - _queryLotteryTaskListWithForce__lastQueryLotteryTime)) {
        _sLastQueriedSceneCode = &cf_ANTFOREST_NORMAL_DRAW_TASK;
        _queryLotteryTaskListWithForce__lastQueryLotteryTime = extraout_d0;
        notifyActiveH5PageToRefresh(param_1);
        puVar3 = PTR__OBJC_CLASS___NSString_001416d0;
        IVar6 = NSDate::date((ID)PTR__OBJC_CLASS___NSDate_00141768);
        NSDate::timeIntervalSince1970(IVar6);
        NSString::stringWithFormat_((ID)puVar3,&cf__ld);
        (*(code *)PTR__objc_release_00124188)(IVar6);
        IVar6 = lotteryH5Url(param_1);
        if (IVar6 == 0) {
          local_108 = urlForSceneCode_bridge_(param_1,0x12c4b8,self);
          local_80 = local_108;
        }
        else {
          local_108 = IVar6;
        }
        uVar7 = (*(code *)PTR__objc_retain_00124190)(local_108);
        if (IVar6 == 0) {
          (*(code *)PTR__objc_release_00124188)(local_80);
        }
        (*(code *)PTR__objc_release_00124188)(IVar6);
        IVar6 = lotteryH5Url(param_1);
        if (IVar6 == 0) {
          local_118 = urlForSceneCode_bridge_(param_1,0x12c498,self);
          local_98 = local_118;
        }
        else {
          local_118 = IVar6;
        }
        uVar8 = (*(code *)PTR__objc_retain_00124190)(local_118);
        if (IVar6 == 0) {
          (*(code *)PTR__objc_release_00124188)(local_98);
        }
        (*(code *)PTR__objc_release_00124188)(IVar6);
        puVar3 = PTR__OBJC_CLASS___NSString_001416d0;
        IVar6 = getNumberRandom_((ID)PTR_AntForestManager_001416e8,0xf);
        IVar9 = NSString::stringWithFormat_
                          ((ID)puVar3,
                           &
                           cf____handlerName___rpc___data____operationType___com_alipay_antieptask_listTaskopengreen___showError__false__showLoading__false__headers____source___chInfo_ch_appcenter__chsub_9patch___ags_source___chInfo_ch_appcenter__chsub_9patch____requestData_____sceneCode___ANTFOREST_NORMAL_DRAW_TASK___source___ANTFOREST___requestType___RPC_____getResponse__true___callbackId___rpc_________
                          );
        (*(code *)PTR__objc_release_00124188)(IVar6);
        objc_stub::_doFlushMessageQueue_url_(self,IVar9,uVar7);
        puVar3 = PTR__OBJC_CLASS___NSString_001416d0;
        IVar6 = getNumberRandom_((ID)PTR_AntForestManager_001416e8,0xf);
        IVar9 = NSString::stringWithFormat_
                          ((ID)puVar3,
                           &
                           cf____handlerName___rpc___data____operationType___com_alipay_antieptask_listTaskopengreen___showError__false__showLoading__false__headers____source___chInfo_ch_appcenter__chsub_9patch___ags_source___chInfo_ch_appcenter__chsub_9patch____requestData_____sceneCode___ANTFOREST_ACTIVITY_DRAW_TASK___source___ANTFOREST___requestType___RPC_____getResponse__true___callbackId___rpc_________
                          );
        (*(code *)PTR__objc_release_00124188)(IVar6);
        objc_stub::_doFlushMessageQueue_url_(self,IVar9,uVar8);
      }
    }
  }
  return;
}

