
/* WARNING: Function: _objc_storeStrong replaced with injection: _objc_store_fixup */
/* WARNING: Function: _objc_retainAutoreleasedReturnValue replaced with injection:
   _objc_retain_fixup */
/* Function Stack Size: 0x18 bytes */

void AntForestManager::cleanFriendsOcean_(ID param_1,SEL param_2,ID param_3)

{
  undefined *self;
  bool bVar1;
  ulong uVar2;
  ID IVar3;
  ID IVar4;
  ID self_00;
  ID self_01;
  ID IVar5;
  cfstringStruct *pcVar6;
  cfstringStruct *local_110;
  ID local_d0;
  cfstringStruct *local_88;
  ID local_78;
  
  uVar2 = _isWithinTaskActiveHours();
  if (((uVar2 & 1) != 0) && (IVar3 = objc_stub::length(param_3), IVar3 != 0)) {
    setLastCleanedOceanUserId_(param_1,param_3);
    self = PTR__OBJC_CLASS___NSString_001416d0;
    IVar3 = NSDate::date((ID)PTR__OBJC_CLASS___NSDate_00141768);
    NSDate::timeIntervalSince1970(IVar3);
    NSString::stringWithFormat_((ID)self,&cf__ld);
    (*(code *)PTR__objc_release_00124188)(IVar3);
    getNumberRandom_((ID)PTR_AntForestManager_001416e8,0xf);
    getNumberRandom_((ID)PTR_AntForestManager_001416e8,0x10);
    NSString::stringWithFormat_
              ((ID)PTR__OBJC_CLASS___NSString_001416d0,&cf_rpc_af_silent_ocean______);
    IVar3 = NSString::stringWithFormat_
                      ((ID)PTR__OBJC_CLASS___NSString_001416d0,
                       &
                       cf____handlerName___rpc___data____operationType___alipay_antocean_ocean_h5_cleanFriendOcean___showError__false__showLoading__false__requestData_____cleanedUserId________userId________source___ANT_FOREST___uniqueId____________appName___antocean___facadeName___InteractController___methodName___cleanFriendsOcean___getResponse__true___callbackId________
                      );
    IVar4 = oceanBridge(param_1);
    if (IVar4 == 0) {
      local_d0 = jsBridge(param_1);
      local_78 = local_d0;
    }
    else {
      local_d0 = IVar4;
    }
    self_00 = (*(code *)PTR__objc_retain_00124190)(local_d0);
    if (IVar4 == 0) {
      (*(code *)PTR__objc_release_00124188)(local_78);
    }
    (*(code *)PTR__objc_release_00124188)(IVar4);
    local_88 = (cfstringStruct *)
               NSString::stringWithFormat_
                         ((ID)PTR__OBJC_CLASS___NSString_001416d0,
                          &
                          cf_https___2021003115672468_h5app_alipay_com_www_index_html_fromAct_SAIL_AWAY_userId____interactFlags__source_ANT_FOREST___webview_options___ttb__3Dauto__26pd__3DNO__26bc__3D1324950
                         );
    IVar4 = oceanBridge(param_1);
    bVar1 = false;
    if (self_00 == IVar4) {
      self_01 = oceanH5Url(param_1);
      IVar5 = objc_stub::length(self_01);
      bVar1 = IVar5 != 0;
      (*(code *)PTR__objc_release_00124188)(self_01);
    }
    (*(code *)PTR__objc_release_00124188)(IVar4);
    if (bVar1) {
      pcVar6 = (cfstringStruct *)oceanH5Url(param_1);
      (*(code *)PTR__objc_release_00124188)(local_88);
      local_88 = pcVar6;
    }
    else {
      IVar4 = jsBridge(param_1);
      (*(code *)PTR__objc_release_00124188)();
      if (self_00 == IVar4) {
        pcVar6 = (cfstringStruct *)effectiveUrlForBridge_(param_1,self_00);
        if (pcVar6 == (cfstringStruct *)0x0) {
          local_110 = &cf_https___render_alipay_com_p_yuyan_180020010001247580_home_html;
        }
        else {
          local_110 = pcVar6;
        }
        local_88 = local_110;
        (*(code *)PTR__objc_release_00124188)(pcVar6);
      }
    }
    if (self_00 != 0) {
      objc_stub::_doFlushMessageQueue_url_(self_00,IVar3,local_88);
    }
  }
  return;
}

