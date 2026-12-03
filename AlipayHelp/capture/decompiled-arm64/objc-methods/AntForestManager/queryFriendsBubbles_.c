
/* WARNING: Function: _objc_storeStrong replaced with injection: _objc_store_fixup */
/* WARNING: Function: _objc_retainAutoreleasedReturnValue replaced with injection:
   _objc_retain_fixup */
/* Function Stack Size: 0x18 bytes */

void AntForestManager::queryFriendsBubbles_(ID param_1,SEL param_2,ID param_3)

{
  undefined *self;
  u_int32_t uVar1;
  ID IVar2;
  ID IVar3;
  ID IVar4;
  
  IVar2 = sharedLock((ID)PTR_AntForestManager_001416e8);
  objc_stub::lock(IVar2);
  (*(code *)PTR__objc_release_00124188)(IVar2);
  (*(code *)PTR__objc_retain_00124190)(&cf_20241025);
  self = PTR__OBJC_CLASS___NSString_001416d0;
  IVar2 = NSDate::date((ID)PTR__OBJC_CLASS___NSDate_00141768);
  NSDate::timeIntervalSince1970(IVar2);
  NSString::stringWithFormat_((ID)self,&cf__ld);
  (*(code *)PTR__objc_release_00124188)(IVar2);
  getNumberRandom_((ID)PTR_AntForestManager_001416e8,0xf);
  NSString::stringWithFormat_
            ((ID)PTR__OBJC_CLASS___NSString_001416d0,&cf_rpc_af_silent_friend______);
  IVar2 = NSString::stringWithFormat_
                    ((ID)PTR__OBJC_CLASS___NSString_001416d0,
                     &
                     cf____handlerName___rpc___data____operationType___alipay_antforest_forest_h5_queryFriendHomePage___showError__false__showLoading__false__requestData_____userId________version________source___chInfo_ch_appcenter__chsub_9patch___fromAct___TAKE_LOOK___configVersionMap____wateringBubbleConfig___0____skipWhackMole__false__activityParam______currentEnergy__99999999__currentVitalityAmount__8888888_____callbackId________
                    );
  IVar3 = (*(code *)PTR__objc_retain_00124190)
                    (&
                     cf_https___render_alipay_com_p_yuyan_180020010001247580_home_html___webview_options___bc_3D3194732
                    );
  IVar4 = jsBridge(param_1);
  (*(code *)PTR__objc_release_00124188)();
  if (IVar4 != 0) {
    recordStage_(param_1,0x12c018);
    IVar4 = jsBridge(param_1);
    safeFlushBridge_message_url_(param_1,IVar4,IVar2,IVar3);
    (*(code *)PTR__objc_release_00124188)(IVar4);
  }
  uVar1 = _arc4random_uniform(0x8c);
  NSThread::sleepForTimeInterval_
            ((ID)PTR__OBJC_CLASS___NSThread_00141908,DAT_000ec250 + (double)uVar1 / 1000.0);
  IVar2 = sharedLock((ID)PTR_AntForestManager_001416e8);
  objc_stub::unlock(IVar2);
  (*(code *)PTR__objc_release_00124188)(IVar2);
  return;
}

