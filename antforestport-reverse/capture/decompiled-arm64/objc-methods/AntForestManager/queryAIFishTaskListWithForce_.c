
/* WARNING: Function: _objc_retainAutoreleasedReturnValue replaced with injection:
   _objc_retain_fixup */
/* WARNING: Function: _objc_storeStrong replaced with injection: _objc_store_fixup */
/* Function Stack Size: 0x14 bytes */

void AntForestManager::queryAIFishTaskListWithForce_(ID param_1,SEL param_2,bool param_3)

{
  bool bVar1;
  bool bVar2;
  undefined *puVar3;
  bool bVar4;
  ulong uVar5;
  ID IVar6;
  ID self;
  undefined8 uVar7;
  ID IVar8;
  double extraout_d0;
  ID local_108;
  ID local_f8;
  ID local_c8;
  ID local_b8;
  ID local_90;
  ID local_80;
  ID local_58;
  ID local_48;
  
  uVar5 = _isWithinTaskActiveHours();
  if (((uVar5 & 1) != 0) && (bVar4 = enableAutoAIFish(param_1), (bVar4 & 1) != 0)) {
    IVar6 = aiFishBridge(param_1);
    bVar2 = false;
    bVar1 = false;
    if (IVar6 == 0) {
      local_48 = rewardTaskBridge(param_1);
      bVar2 = true;
      bVar1 = local_48 == 0;
      if (bVar1) {
        local_c8 = jsBridge(param_1);
        local_58 = local_c8;
      }
      else {
        local_c8 = local_48;
      }
      local_b8 = local_c8;
    }
    else {
      local_b8 = IVar6;
    }
    self = (*(code *)PTR__objc_retain_00124190)(local_b8);
    if (bVar1) {
      (*(code *)PTR__objc_release_00124188)(local_58);
    }
    if (bVar2) {
      (*(code *)PTR__objc_release_00124188)(local_48);
    }
    (*(code *)PTR__objc_release_00124188)(IVar6);
    if (self != 0) {
      _initDailyTaskCache();
      _sLastQueriedSceneCode = &cf_ANTAIFISH;
      IVar6 = NSDate::date((ID)PTR__OBJC_CLASS___NSDate_00141768);
      NSDate::timeIntervalSince1970(IVar6);
      (*(code *)PTR__objc_release_00124188)(IVar6);
      if (((param_3 & 1) != 0) ||
         (2.0 <= extraout_d0 - _queryAIFishTaskListWithForce__lastQueryAIFishTaskListTime)) {
        _queryAIFishTaskListWithForce__lastQueryAIFishTaskListTime = extraout_d0;
        notifyActiveH5PageToRefresh(param_1);
        puVar3 = PTR__OBJC_CLASS___NSString_001416d0;
        IVar6 = NSDate::date((ID)PTR__OBJC_CLASS___NSDate_00141768);
        NSDate::timeIntervalSince1970(IVar6);
        NSString::stringWithFormat_((ID)puVar3,&cf__ld);
        (*(code *)PTR__objc_release_00124188)(IVar6);
        IVar6 = aiFishH5Url(param_1);
        bVar2 = false;
        bVar1 = false;
        if (IVar6 == 0) {
          local_80 = effectiveUrlForBridge_(param_1,self);
          bVar2 = true;
          bVar1 = local_80 == 0;
          if (bVar1) {
            local_108 = effectiveUrlForSceneCode_(param_1,0x12c2d8);
            local_90 = local_108;
          }
          else {
            local_108 = local_80;
          }
          local_f8 = local_108;
        }
        else {
          local_f8 = IVar6;
        }
        uVar7 = (*(code *)PTR__objc_retain_00124190)(local_f8);
        if (bVar1) {
          (*(code *)PTR__objc_release_00124188)(local_90);
        }
        if (bVar2) {
          (*(code *)PTR__objc_release_00124188)(local_80);
        }
        (*(code *)PTR__objc_release_00124188)(IVar6);
        puVar3 = PTR__OBJC_CLASS___NSString_001416d0;
        IVar6 = getNumberRandom_((ID)PTR_AntForestManager_001416e8,0xf);
        IVar8 = NSString::stringWithFormat_
                          ((ID)puVar3,
                           &
                           cf____handlerName___rpc___data____operationType___com_alipay_antieptask_listTaskopengreen___showError__false__showLoading__false__headers____source___chInfo_ch_appcenter__chsub_9patch___ags_source___chInfo_ch_appcenter__chsub_9patch____requestData_____sceneCode___ANTAIFISH___source___ANT_OCEAN___requestType___RPC_____getResponse__true___callbackId___rpc_________
                          );
        (*(code *)PTR__objc_release_00124188)(IVar6);
        objc_stub::_doFlushMessageQueue_url_(self,IVar8,uVar7);
      }
    }
  }
  return;
}

