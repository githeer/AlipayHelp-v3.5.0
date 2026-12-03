
/* WARNING: Function: _objc_storeStrong replaced with injection: _objc_store_fixup */
/* WARNING: Function: _objc_retainAutoreleasedReturnValue replaced with injection:
   _objc_retain_fixup */
/* WARNING: Function: _objc_retainAutoreleaseReturnValue replaced with injection: _objc_retain_fixup
    */

void _silentlyPrefetchTaskUrl(ID param_1)

{
  undefined *puVar1;
  ID IVar2;
  ID self;
  uint local_104;
  ID local_100;
  ID local_e8;
  ID local_d8;
  undefined *local_c0;
  undefined4 local_b8;
  undefined4 local_b4;
  code *local_b0;
  undefined *local_a8;
  undefined8 local_a0;
  undefined8 local_98;
  byte local_89;
  undefined8 local_88;
  ID local_80;
  ID local_78;
  ID local_70;
  ID local_68;
  ID local_60;
  ID local_50;
  ID local_48;
  ID local_38;
  ID local_28;
  
  local_28 = param_1;
  IVar2 = objc_stub::length(param_1);
  if (IVar2 != 0) {
    local_38 = (*(code *)PTR__objc_retain_00124190)(local_28);
    IVar2 = objc_stub::containsString_(local_28,&cf_url_);
    if ((IVar2 & 1) != 0) {
      local_48 = objc_stub::rangeOfString_(local_28,&cf_url_);
      local_50 = objc_stub::substringFromIndex_(local_28,local_48 + 4);
      local_60 = objc_stub::rangeOfString_(local_50,&cf__);
      if (local_60 == 0x7fffffffffffffff) {
        IVar2 = objc_stub::stringByRemovingPercentEncoding(local_50,0);
        if (IVar2 == 0) {
          local_100 = local_50;
        }
        else {
          local_100 = IVar2;
        }
        local_38 = local_100;
        (*(code *)PTR__objc_release_00124188)(IVar2);
      }
      else {
        local_68 = objc_stub::substringToIndex_(local_50,local_60);
        IVar2 = objc_stub::stringByRemovingPercentEncoding(local_68);
        if (IVar2 == 0) {
          local_d8 = local_68;
        }
        else {
          local_d8 = IVar2;
        }
        local_70 = (*(code *)PTR__objc_retain_00124190)(local_d8);
        (*(code *)PTR__objc_release_00124188)(IVar2);
        IVar2 = objc_stub::hasPrefix_(local_70,&cf_http___);
        if (((IVar2 & 1) == 0) &&
           (IVar2 = objc_stub::hasPrefix_(local_70,&cf_https___), (IVar2 & 1) == 0)) {
          IVar2 = objc_stub::stringByRemovingPercentEncoding(local_50);
          if (IVar2 == 0) {
            local_e8 = local_50;
          }
          else {
            local_e8 = IVar2;
          }
          local_38 = local_e8;
          (*(code *)PTR__objc_release_00124188)(IVar2);
        }
        else {
          local_38 = local_70;
        }
        local_70 = 0;
        local_68 = 0;
      }
      local_50 = 0;
    }
    IVar2 = objc_stub::hasPrefix_(local_38,&cf_http___);
    if ((((IVar2 & 1) != 0) ||
        (IVar2 = objc_stub::hasPrefix_(local_38,&cf_https___), (IVar2 & 1) != 0)) &&
       (local_78 = NSURL::URLWithString_((ID)PTR__OBJC_CLASS___NSURL_00141888,local_38),
       local_78 != 0)) {
      local_80 = NSMutableURLRequest::requestWithURL_cachePolicy_timeoutInterval_
                           ((ID)PTR__OBJC_CLASS___NSMutableURLRequest_00141938,0x4020000000000000,
                            local_78,1);
      local_88 = (*(code *)PTR__objc_retain_00124190)
                           (&
                            cf_Mozilla_5_0_iPhone_CPUiPhoneOS16_2likeMacOSX_AppleWebKit_605_1_15_KHTML_likeGecko_Mobile_15E148NebulaAlipayDefined_nt_WIFI_ws_393_759_fx_393_852_AliApp_AP_12_12_16_6000_AlipayClient_12_12_16_6000Language_zh_Hans
                           );
      objc_stub::setValue_forHTTPHeaderField_(local_80,local_88,&cf_User_Agent);
      IVar2 = NSURLSession::sharedSession((ID)PTR__OBJC_CLASS___NSURLSession_00141940);
      self = NSURLSession::dataTaskWithRequest_completionHandler_
                       (IVar2,local_80,&___block_literal_global_3276);
      NSURLSession::resume(self);
      (*(code *)PTR__objc_release_00124188)(self);
      (*(code *)PTR__objc_release_00124188)(IVar2);
      IVar2 = objc_stub::containsString_(local_38,&cf_taobao_com);
      local_104 = 1;
      if ((IVar2 & 1) == 0) {
        IVar2 = objc_stub::containsString_(local_38,&cf_starlink);
        local_104 = 1;
        if ((IVar2 & 1) == 0) {
          IVar2 = objc_stub::containsString_(local_38,&cf_tmall_com);
          local_104 = 1;
          if ((IVar2 & 1) == 0) {
            IVar2 = objc_stub::containsString_(local_38,&cf_goofish_com);
            local_104 = 1;
            if ((IVar2 & 1) == 0) {
              IVar2 = objc_stub::containsString_(local_38,&cf_qiandao);
              local_104 = 1;
              if ((IVar2 & 1) == 0) {
                IVar2 = objc_stub::containsString_(local_28,&cf_taobao);
                local_104 = 1;
                if ((IVar2 & 1) == 0) {
                  IVar2 = objc_stub::containsString_(local_28,&cf_starlink);
                  local_104 = (uint)IVar2;
                }
              }
            }
          }
        }
      }
      puVar1 = PTR___dispatch_main_q_00124240;
      local_89 = (byte)local_104 & 1;
      if ((local_104 & 1) != 0) {
        local_c0 = PTR___NSConcreteStackBlock_00124210;
        local_b8 = 0xc2000000;
        local_b4 = 0;
        local_b0 = ___silentlyPrefetchTaskUrl_block_invoke_2;
        local_a8 = &___block_descriptor_48_e8_32s40s_e5_v8__0l;
        local_a0 = (*(code *)PTR__objc_retain_00124190)(local_88);
        local_98 = (*(code *)PTR__objc_retain_00124190)(local_80);
        _dispatch_async(puVar1,&local_c0);
        (*(code *)PTR__objc_release_00124188)(puVar1);
      }
    }
  }
  return;
}

