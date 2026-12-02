
/* WARNING: Function: _objc_retainAutoreleasedReturnValue replaced with injection:
   _objc_retain_fixup */
/* WARNING: Function: _objc_storeStrong replaced with injection: _objc_store_fixup */
/* WARNING: Restarted to delay deadcode elimination for space: ram */
/* Function Stack Size: 0x10 bytes */

void AntForestManager::doOrchardChangeSeed(ID param_1,SEL param_2)

{
  undefined *self;
  bool bVar1;
  ID IVar2;
  ID IVar3;
  ID IVar4;
  double extraout_d0;
  ID local_98;
  ID local_48;
  
  bVar1 = enableAutoFarmTasks(param_1);
  if ((bVar1 & 1) != 0) {
    IVar2 = NSDate::date((ID)PTR__OBJC_CLASS___NSDate_00141768);
    NSDate::timeIntervalSince1970(IVar2);
    (*(code *)PTR__objc_release_00124188)(IVar2);
    if (120.0 <= extraout_d0 - _doOrchardChangeSeed_lastSeedTime) {
      _doOrchardChangeSeed_lastSeedTime = extraout_d0;
      IVar2 = farmBridge(param_1);
      if (IVar2 == 0) {
        local_98 = jsBridge(param_1);
        local_48 = local_98;
      }
      else {
        local_98 = IVar2;
      }
      IVar3 = (*(code *)PTR__objc_retain_00124190)(local_98);
      if (IVar2 == 0) {
        (*(code *)PTR__objc_release_00124188)(local_48);
      }
      (*(code *)PTR__objc_release_00124188)(IVar2);
      if (IVar3 == 0) {
        IVar2 = (*(code *)PTR__objc_retain_00124190)(&::cf__);
        executeFarmScriptOnWebView_(param_1,IVar2);
        recordStage_(param_1,0x12d1f8);
      }
      else {
        NSString::stringWithFormat_((ID)PTR__OBJC_CLASS___NSString_001416d0,&cf__ld);
        self = PTR__OBJC_CLASS___NSString_001416d0;
        IVar2 = getNumberRandom_((ID)PTR_AntForestManager_001416e8,0xf);
        IVar4 = NSString::stringWithFormat_
                          ((ID)self,&
                                    cf____handlerName___rpc___data____operationType___com_alipay_antfarm_orchardSeedList___showError__false__showLoading__false__headers____source___chInfo_ch_appcenter__chsub_9patch___ags_source___chInfo_ch_appcenter__chsub_9patch____requestData_____from___SEED_LIST___page__0____getResponse__true___callbackId___rpc_______seedl___
                          );
        (*(code *)PTR__objc_release_00124188)(IVar2);
        IVar2 = effectiveUrlForBridge_(param_1,IVar3);
        safeFlushBridge_message_url_(param_1,IVar3,IVar4,IVar2);
        (*(code *)PTR__objc_release_00124188)(IVar2);
        recordStage_(param_1,0x12d1b8);
      }
    }
  }
  return;
}

