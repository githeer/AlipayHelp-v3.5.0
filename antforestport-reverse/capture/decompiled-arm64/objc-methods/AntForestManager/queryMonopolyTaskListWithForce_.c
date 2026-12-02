
/* WARNING: Function: _objc_retainAutoreleasedReturnValue replaced with injection:
   _objc_retain_fixup */
/* WARNING: Function: _objc_storeStrong replaced with injection: _objc_store_fixup */
/* Function Stack Size: 0x14 bytes */

void AntForestManager::queryMonopolyTaskListWithForce_(ID param_1,SEL param_2,bool param_3)

{
  bool bVar1;
  bool bVar2;
  undefined *puVar3;
  bool bVar4;
  ulong uVar5;
  ID self;
  ID IVar6;
  ID IVar7;
  undefined8 uVar8;
  double extraout_d0;
  ID local_e0;
  ID local_d0;
  ID local_80;
  ID local_70;
  
  uVar5 = _isWithinTaskActiveHours();
  if ((((uVar5 & 1) != 0) && (bVar4 = enableAutoPatrolNew(param_1), (bVar4 & 1) != 0)) &&
     (self = monopolyBridge(param_1), self != 0)) {
    _initDailyTaskCache();
    IVar6 = NSDate::date((ID)PTR__OBJC_CLASS___NSDate_00141768);
    NSDate::timeIntervalSince1970(IVar6);
    (*(code *)PTR__objc_release_00124188)(IVar6);
    if (((param_3 & 1) != 0) ||
       (2.0 <= extraout_d0 - _queryMonopolyTaskListWithForce__lastQueryMonopolyTime)) {
      _sLastQueriedSceneCode = &cf_ANTFOREST_MONOPOLY_TASK_HSDWY;
      _queryMonopolyTaskListWithForce__lastQueryMonopolyTime = extraout_d0;
      notifyActiveH5PageToRefresh(param_1);
      puVar3 = PTR__OBJC_CLASS___NSString_001416d0;
      IVar6 = NSDate::date((ID)PTR__OBJC_CLASS___NSDate_00141768);
      NSDate::timeIntervalSince1970(IVar6);
      NSString::stringWithFormat_((ID)puVar3,&cf__ld);
      (*(code *)PTR__objc_release_00124188)(IVar6);
      IVar6 = (*(code *)PTR__objc_retain_00124190)(&cf_ANTFOREST_MONOPOLY_TASK_HSDWY);
      IVar7 = monopolyH5Url(param_1);
      bVar2 = false;
      bVar1 = false;
      if (IVar7 == 0) {
        local_70 = effectiveUrlForBridge_(param_1,self);
        bVar2 = true;
        bVar1 = local_70 == 0;
        if (bVar1) {
          local_e0 = effectiveUrlForSceneCode_(param_1,IVar6);
          local_80 = local_e0;
        }
        else {
          local_e0 = local_70;
        }
        local_d0 = local_e0;
      }
      else {
        local_d0 = IVar7;
      }
      uVar8 = (*(code *)PTR__objc_retain_00124190)(local_d0);
      if (bVar1) {
        (*(code *)PTR__objc_release_00124188)(local_80);
      }
      if (bVar2) {
        (*(code *)PTR__objc_release_00124188)(local_70);
      }
      (*(code *)PTR__objc_release_00124188)(IVar7);
      puVar3 = PTR__OBJC_CLASS___NSString_001416d0;
      IVar6 = getNumberRandom_((ID)PTR_AntForestManager_001416e8,0xf);
      IVar7 = NSString::stringWithFormat_
                        ((ID)puVar3,
                         &
                         cf____handlerName___rpc___data____operationType___com_alipay_antieptask_listTaskopengreen___showError__false__showLoading__false__headers____source___chInfo_ch_appcenter__chsub_9patch___ags_source___chInfo_ch_appcenter__chsub_9patch____requestData_____sceneCode________source___ANTFOREST___requestType___RPC_____getResponse__true___callbackId___rpc_________
                        );
      (*(code *)PTR__objc_release_00124188)(IVar6);
      objc_stub::_doFlushMessageQueue_url_(self,IVar7,uVar8);
    }
  }
  return;
}

