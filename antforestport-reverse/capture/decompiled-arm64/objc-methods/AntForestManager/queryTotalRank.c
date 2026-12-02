
/* WARNING: Function: _objc_retainAutoreleasedReturnValue replaced with injection:
   _objc_retain_fixup */
/* WARNING: Function: _objc_storeStrong replaced with injection: _objc_store_fixup */
/* Function Stack Size: 0x10 bytes */

void AntForestManager::queryTotalRank(ID param_1,SEL param_2)

{
  undefined *self;
  ID IVar1;
  ID IVar2;
  ID IVar3;
  double extraout_d0;
  double dVar4;
  
  IVar1 = NSDate::date((ID)PTR__OBJC_CLASS___NSDate_00141768);
  NSDate::timeIntervalSince1970(IVar1);
  (*(code *)PTR__objc_release_00124188)(IVar1);
  dVar4 = lastPkInteractionTime(param_1);
  if ((dVar4 <= 0.0) || (dVar4 = lastPkInteractionTime(param_1), 25.0 <= extraout_d0 - dVar4)) {
    (*(code *)PTR__objc_retain_00124190)(&cf_20241025);
    self = PTR__OBJC_CLASS___NSString_001416d0;
    IVar1 = NSDate::date((ID)PTR__OBJC_CLASS___NSDate_00141768);
    NSDate::timeIntervalSince1970(IVar1);
    NSString::stringWithFormat_((ID)self,&cf__ld);
    (*(code *)PTR__objc_release_00124188)(IVar1);
    getNumberRandom_((ID)PTR_AntForestManager_001416e8,0x10);
    IVar1 = NSString::stringWithFormat_
                      ((ID)PTR__OBJC_CLASS___NSString_001416d0,&cf_rpc_af_silent_rank______);
    setLastSilentRankCallbackId_(param_1,IVar1);
    IVar1 = NSString::stringWithFormat_
                      ((ID)PTR__OBJC_CLASS___NSString_001416d0,
                       &
                       cf____handlerName___rpc___data____operationType___alipay_antmember_forest_h5_queryEnergyRanking___showError__false__showLoading__false__headers____source___chInfo_ch_appcenter__chsub_9patch___ags_source___chInfo_ch_appcenter__chsub_9patch____requestData_____rankType___energyRank___periodType___total___version________startNum__1__startIndex__0__pageSize__200__contactsStatus___N___source___chInfo_ch_appcenter__chsub_9patch_____getResponse__true___callbackId________
                      );
    IVar2 = (*(code *)PTR__objc_retain_00124190)
                      (&cf_https___render_alipay_com_p_yuyan_180020010001247580_home_html);
    IVar3 = jsBridge(param_1);
    (*(code *)PTR__objc_release_00124188)();
    if (IVar3 != 0) {
      recordStage_(param_1,0x130cd8);
      IVar3 = jsBridge(param_1);
      safeFlushBridge_message_url_(param_1,IVar3,IVar1,IVar2);
      (*(code *)PTR__objc_release_00124188)(IVar3);
    }
  }
  else {
    recordStage_(param_1,0x130c78);
  }
  return;
}

