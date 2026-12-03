
/* WARNING: Function: _objc_retainAutoreleasedReturnValue replaced with injection:
   _objc_retain_fixup */
/* WARNING: Function: _objc_storeStrong replaced with injection: _objc_store_fixup */
/* Function Stack Size: 0x10 bytes */

void AntForestManager::spreadOrchardManureIfPossible(ID param_1,SEL param_2)

{
  undefined *puVar1;
  bool bVar2;
  ID IVar3;
  undefined8 uVar4;
  ID IVar5;
  ID IVar6;
  ID IVar7;
  double extraout_d0;
  ID local_a0;
  ID local_60;
  
  bVar2 = enableAutoFarmTasks(param_1);
  if (((bVar2 & 1) != 0) && (IVar3 = farmBridge(param_1), IVar3 != 0)) {
    uVar4 = _getCurrentDateString();
    IVar5 = NSUserDefaults::standardUserDefaults((ID)PTR__OBJC_CLASS___NSUserDefaults_001416c8);
    IVar5 = NSUserDefaults::stringForKey_(IVar5,&cf_orchardManureDoneDate);
    IVar6 = NSUserDefaults::isEqualToString_(IVar5,uVar4);
    (*(code *)PTR__objc_release_00124188)(IVar5);
    if ((IVar6 & 1) == 0) {
      IVar5 = effectiveUrlForSceneCode_(param_1,0x128198);
      if (IVar5 == 0) {
        local_a0 = effectiveUrlForBridge_(param_1,IVar3);
        local_60 = local_a0;
      }
      else {
        local_a0 = IVar5;
      }
      IVar6 = (*(code *)PTR__objc_retain_00124190)(local_a0);
      if (IVar5 == 0) {
        (*(code *)PTR__objc_release_00124188)(local_60);
      }
      (*(code *)PTR__objc_release_00124188)(IVar5);
      puVar1 = PTR__OBJC_CLASS___NSString_001416d0;
      IVar5 = NSDate::date((ID)PTR__OBJC_CLASS___NSDate_00141768);
      NSDate::timeIntervalSince1970(IVar5);
      NSString::stringWithFormat_((ID)puVar1,&cf__ld);
      (*(code *)PTR__objc_release_00124188)(IVar5);
      puVar1 = PTR__OBJC_CLASS___NSString_001416d0;
      IVar5 = getNumberRandom_((ID)PTR_AntForestManager_001416e8,0xf);
      IVar7 = NSString::stringWithFormat_
                        ((ID)puVar1,
                         &
                         cf____handlerName___rpc___data____operationType___com_alipay_antfarm_orchardIndex___showError__false__showLoading__false__headers____source___ch_appcenter__chsub_9patch___ags_source___ch_appcenter__chsub_9patch____requestData_____inHomepage___true___requestType___NORMAL___sceneCode___ORCHARD___source___ch_appcenter__chsub_9patch___version___0_1_2411251623_29_____getResponse__true___callbackId___rpc_______oidx___
                        );
      (*(code *)PTR__objc_release_00124188)(IVar5);
      safeFlushBridge_message_url_(param_1,IVar3,IVar7,IVar6);
      IVar3 = NSDate::date((ID)PTR__OBJC_CLASS___NSDate_00141768);
      NSDate::timeIntervalSince1970(IVar3);
      setManorManureIndexSentAt_(param_1,extraout_d0);
      (*(code *)PTR__objc_release_00124188)(IVar3);
      recordStage_(param_1,0x12ca58);
    }
  }
  return;
}

