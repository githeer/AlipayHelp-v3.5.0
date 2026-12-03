
/* WARNING: Function: _objc_retainAutoreleasedReturnValue replaced with injection:
   _objc_retain_fixup */
/* WARNING: Function: _objc_storeStrong replaced with injection: _objc_store_fixup */
/* Function Stack Size: 0x18 bytes */

void AntForestManager::queryRankPage_(ID param_1,SEL param_2,long_long param_3)

{
  undefined *self;
  bool bVar1;
  bool bVar2;
  ID IVar3;
  ID IVar4;
  ID IVar5;
  
  bVar2 = enableAutoCollect(param_1);
  bVar1 = true;
  if ((bVar2 & 1) != 0) {
    IVar3 = jsBridge(param_1);
    bVar1 = IVar3 == 0;
    (*(code *)PTR__objc_release_00124188)(IVar3);
  }
  if (!bVar1) {
    (*(code *)PTR__objc_retain_00124190)(&cf_20241025);
    self = PTR__OBJC_CLASS___NSString_001416d0;
    IVar3 = NSDate::date((ID)PTR__OBJC_CLASS___NSDate_00141768);
    NSDate::timeIntervalSince1970(IVar3);
    NSString::stringWithFormat_((ID)self,&cf__ld);
    (*(code *)PTR__objc_release_00124188)(IVar3);
    getNumberRandom_((ID)PTR_AntForestManager_001416e8,0x10);
    IVar3 = NSString::stringWithFormat_
                      ((ID)PTR__OBJC_CLASS___NSString_001416d0,&cf_rpc_af_silent_rank_______p_ld);
    setLastSilentRankCallbackId_(param_1,IVar3);
    IVar3 = NSString::stringWithFormat_
                      ((ID)PTR__OBJC_CLASS___NSString_001416d0,
                       &
                       cf____handlerName___rpc___data____operationType___alipay_antmember_forest_h5_queryEnergyRanking___showError__false__showLoading__false__headers____source___chInfo_ch_appcenter__chsub_9patch___ags_source___chInfo_ch_appcenter__chsub_9patch____requestData_____rankType___energyRank___periodType___total___version________startIndex___ld__pageSize__200__contactsStatus___N___source___chInfo_ch_appcenter__chsub_9patch_____getResponse__true___callbackId________
                      );
    IVar4 = (*(code *)PTR__objc_retain_00124190)
                      (&cf_https___render_alipay_com_p_yuyan_180020010001247580_home_html);
    IVar5 = NSString::stringWithFormat_
                      ((ID)PTR__OBJC_CLASS___NSString_001416d0,&cfstringStruct_00130c58);
    recordStage_(param_1,IVar5);
    (*(code *)PTR__objc_release_00124188)(IVar5);
    IVar5 = jsBridge(param_1);
    safeFlushBridge_message_url_(param_1,IVar5,IVar3,IVar4);
    (*(code *)PTR__objc_release_00124188)(IVar5);
  }
  return;
}

