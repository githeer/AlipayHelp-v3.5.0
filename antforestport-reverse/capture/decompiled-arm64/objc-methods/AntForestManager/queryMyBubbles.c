
/* WARNING: Function: _objc_retainAutoreleasedReturnValue replaced with injection:
   _objc_retain_fixup */
/* WARNING: Function: _objc_storeStrong replaced with injection: _objc_store_fixup */
/* WARNING: Restarted to delay deadcode elimination for space: ram */
/* Function Stack Size: 0x10 bytes */

void AntForestManager::queryMyBubbles(ID param_1,SEL param_2)

{
  undefined *self;
  ID IVar1;
  ID IVar2;
  ID IVar3;
  double extraout_d0;
  
  IVar1 = NSDate::date((ID)PTR__OBJC_CLASS___NSDate_00141768);
  NSDate::timeIntervalSince1970(IVar1);
  (*(code *)PTR__objc_release_00124188)(IVar1);
  if (10.0 <= extraout_d0 - _lastMyBubblesQueryTime) {
    _lastMyBubblesQueryTime = extraout_d0;
    recordStage_(param_1,0x12bf98);
    IVar1 = sharedLock((ID)PTR_AntForestManager_001416e8);
    objc_stub::lock(IVar1);
    (*(code *)PTR__objc_release_00124188)(IVar1);
    (*(code *)PTR__objc_retain_00124190)(&cf_20241025);
    self = PTR__OBJC_CLASS___NSString_001416d0;
    IVar1 = NSDate::date((ID)PTR__OBJC_CLASS___NSDate_00141768);
    NSDate::timeIntervalSince1970(IVar1);
    NSString::stringWithFormat_((ID)self,&cf__ld);
    (*(code *)PTR__objc_release_00124188)(IVar1);
    getNumberRandom_((ID)PTR_AntForestManager_001416e8,0x10);
    IVar1 = NSString::stringWithFormat_
                      ((ID)PTR__OBJC_CLASS___NSString_001416d0,
                       &
                       cf____handlerName___rpc___data____operationType___alipay_antforest_forest_h5_queryHomePage___showError__false__showLoading__false__requestData_____version________source___chInfo_ch_appcenter__chsub_9patch___configVersionMap____wateringBubbleConfig___0____skipWhackMole__false__activityParam_________callbackId___rpc_________
                      );
    IVar2 = (*(code *)PTR__objc_retain_00124190)
                      (&
                       cf_https___render_alipay_com_p_yuyan_180020010001247580_home_html___webview_options___bc_3D3194732
                      );
    IVar3 = jsBridge(param_1);
    (*(code *)PTR__objc_release_00124188)();
    if (IVar3 != 0) {
      IVar3 = jsBridge(param_1);
      safeFlushBridge_message_url_(param_1,IVar3,IVar1,IVar2);
      (*(code *)PTR__objc_release_00124188)(IVar3);
      queryUsingCreatureInfo(param_1);
    }
    NSThread::sleepForTimeInterval_((ID)PTR__OBJC_CLASS___NSThread_00141908,DAT_000ec250);
    IVar1 = sharedLock((ID)PTR_AntForestManager_001416e8);
    objc_stub::unlock(IVar1);
    (*(code *)PTR__objc_release_00124188)(IVar1);
  }
  return;
}

