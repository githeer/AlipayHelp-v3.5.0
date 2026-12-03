
/* WARNING: Function: _objc_retainAutoreleasedReturnValue replaced with injection:
   _objc_retain_fixup */
/* WARNING: Function: _objc_storeStrong replaced with injection: _objc_store_fixup */
/* WARNING: Restarted to delay deadcode elimination for space: ram */
/* Function Stack Size: 0x14 bytes */

void AntForestManager::queryOceanTaskListWithForce_(ID param_1,SEL param_2,bool param_3)

{
  bool bVar1;
  undefined *puVar2;
  bool bVar3;
  bool bVar4;
  ulong uVar5;
  ID IVar6;
  ID IVar7;
  ID IVar8;
  undefined8 uVar9;
  double extraout_d0;
  ID local_158;
  ID local_148;
  ID local_98;
  ID local_88;
  
  uVar5 = _isWithinTaskActiveHours();
  if (((uVar5 & 1) != 0) && (bVar4 = enableAutoOceanTasks(param_1), (bVar4 & 1) != 0)) {
    IVar6 = oceanBridge(param_1);
    bVar3 = true;
    if (IVar6 != 0) {
      IVar7 = oceanBridge(param_1);
      IVar8 = jsBridge(param_1);
      bVar3 = IVar7 == IVar8;
      (*(code *)PTR__objc_release_00124188)(IVar8);
      (*(code *)PTR__objc_release_00124188)(IVar7);
    }
    (*(code *)PTR__objc_release_00124188)(IVar6);
    if ((!bVar3) && (IVar6 = oceanBridge(param_1), IVar6 != 0)) {
      _initDailyTaskCache();
      IVar7 = NSDate::date((ID)PTR__OBJC_CLASS___NSDate_00141768);
      NSDate::timeIntervalSince1970(IVar7);
      (*(code *)PTR__objc_release_00124188)(IVar7);
      if (((param_3 & 1) != 0) ||
         (2.0 <= extraout_d0 - _queryOceanTaskListWithForce__lastQueryOceanTaskListTime)) {
        _queryOceanTaskListWithForce__lastQueryOceanTaskListTime = extraout_d0;
        notifyActiveH5PageToRefresh(param_1);
        puVar2 = PTR__OBJC_CLASS___NSString_001416d0;
        IVar7 = NSDate::date((ID)PTR__OBJC_CLASS___NSDate_00141768);
        NSDate::timeIntervalSince1970(IVar7);
        NSString::stringWithFormat_((ID)puVar2,&cf__ld);
        (*(code *)PTR__objc_release_00124188)(IVar7);
        IVar7 = oceanH5Url(param_1);
        bVar1 = false;
        bVar3 = false;
        if (IVar7 == 0) {
          local_88 = effectiveUrlForBridge_(param_1,IVar6);
          bVar1 = true;
          bVar3 = local_88 == 0;
          if (bVar3) {
            local_158 = effectiveUrlForSceneCode_(param_1,0x12c678);
            local_98 = local_158;
          }
          else {
            local_158 = local_88;
          }
          local_148 = local_158;
        }
        else {
          local_148 = IVar7;
        }
        uVar9 = (*(code *)PTR__objc_retain_00124190)(local_148);
        if (bVar3) {
          (*(code *)PTR__objc_release_00124188)(local_98);
        }
        if (bVar1) {
          (*(code *)PTR__objc_release_00124188)(local_88);
        }
        (*(code *)PTR__objc_release_00124188)(IVar7);
        getNumberRandom_((ID)PTR_AntForestManager_001416e8,0xf);
        NSString::stringWithFormat_((ID)PTR__OBJC_CLASS___NSString_001416d0);
        IVar7 = NSString::stringWithFormat_
                          ((ID)PTR__OBJC_CLASS___NSString_001416d0,
                           &
                           cf____handlerName___rpc___data____operationType___alipay_antocean_ocean_h5_queryTaskList___showError__false__showLoading__false__requestData_____extend______fromAct___dynamic_task___sceneCode___ANTOCEAN_TASK___source___ANT_FOREST___uniqueId________version___20241203_____getResponse__true___callbackId___rpc_________
                          );
        objc_stub::_doFlushMessageQueue_url_(IVar6,IVar7,uVar9);
        getNumberRandom_((ID)PTR_AntForestManager_001416e8,0xf);
        NSString::stringWithFormat_((ID)PTR__OBJC_CLASS___NSString_001416d0,&cf_____);
        IVar7 = NSString::stringWithFormat_
                          ((ID)PTR__OBJC_CLASS___NSString_001416d0,
                           &
                           cf____handlerName___rpc___data____operationType___alipay_antocean_ocean_h5_queryTaskList___showError__false__showLoading__false__requestData_____fromAct___dynamic_task___sceneCode___ANTOCEAN_AVATAR_TASK___source___seaAreaList___uniqueId________version___20241203_____getResponse__true___callbackId___rpc_________
                          );
        objc_stub::_doFlushMessageQueue_url_(IVar6,IVar7,uVar9);
        getNumberRandom_((ID)PTR_AntForestManager_001416e8,0xf);
        NSString::stringWithFormat_((ID)PTR__OBJC_CLASS___NSString_001416d0,&cf_____);
        IVar7 = NSString::stringWithFormat_
                          ((ID)PTR__OBJC_CLASS___NSString_001416d0,
                           &
                           cf____handlerName___rpc___data____operationType___alipay_antocean_ocean_h5_queryHomePage___showError__false__showLoading__false__requestData_____source___ANT_FOREST___uniqueId________version___20241203_____getResponse__true___callbackId___rpc_________
                          );
        objc_stub::_doFlushMessageQueue_url_(IVar6,IVar7,uVar9);
        puVar2 = PTR__OBJC_CLASS___NSString_001416d0;
        IVar7 = getNumberRandom_((ID)PTR_AntForestManager_001416e8,0xf);
        IVar8 = NSString::stringWithFormat_
                          ((ID)puVar2,
                           &
                           cf____handlerName___rpc___data____operationType___com_alipay_antieptask_listTaskopengreen___showError__false__showLoading__false__headers____source___chInfo_ch_appcenter__chsub_9patch___ags_source___chInfo_ch_appcenter__chsub_9patch____requestData_____sceneCode___ANTAIFISH_RESCUE_AND_RESTORE___source___ANT_OCEAN___requestType___RPC_____getResponse__true___callbackId___rpc_________
                          );
        (*(code *)PTR__objc_release_00124188)(IVar7);
        objc_stub::_doFlushMessageQueue_url_(IVar6,IVar8,uVar9);
      }
    }
  }
  return;
}

