
/* WARNING: Function: _objc_retainAutoreleasedReturnValue replaced with injection:
   _objc_retain_fixup */
/* WARNING: Function: _objc_storeStrong replaced with injection: _objc_store_fixup */
/* WARNING: Function: _objc_unsafeClaimAutoreleasedReturnValue replaced with injection:
   _objc_retain_fixup */
/* WARNING: Restarted to delay deadcode elimination for space: ram */

ID ___silentlyPrefetchTaskUrl_block_invoke_2(long param_1)

{
  ID IVar1;
  ID IVar2;
  undefined8 uVar3;
  undefined8 uVar4;
  undefined8 uVar5;
  undefined8 uVar6;
  
  if (_sSilentTaskWebView == 0) {
    IVar1 = _objc_alloc_init(PTR__OBJC_CLASS___WKWebViewConfiguration_00141948);
    WKWebViewConfiguration::setApplicationNameForUserAgent_
              (IVar1,&
                     cf_NebulaAlipayDefined_nt_WIFI_ws_393_759_fx_393_852_AliApp_AP_12_12_16_6000_AlipayClient_12_12_16_6000Language_zh_Hans
              );
    IVar2 = _objc_alloc(PTR__OBJC_CLASS___WKWebView_00141950);
    uVar4 = 0;
    uVar6 = 0x3ff0000000000000;
    uVar5 = 0x3ff0000000000000;
    uVar3 = _CGRectMake(0);
    IVar2 = WKWebView::initWithFrame_configuration_(IVar2,uVar3,uVar4,uVar5,uVar6,IVar1);
    IVar1 = _sSilentTaskWebView;
    _sSilentTaskWebView = IVar2;
    (*(code *)PTR__objc_release_00124188)(IVar1);
    objc_stub::setCustomUserAgent_(_sSilentTaskWebView,*(undefined8 *)(param_1 + 0x20));
    objc_stub::setAlpha_(_sSilentTaskWebView,DAT_000ec3d8);
    objc_stub::setHidden_(_sSilentTaskWebView,1);
    IVar1 = AntForestManager::sharedInstance((ID)PTR_AntForestManager_001416e8);
    objc_stub::setNavigationDelegate_(_sSilentTaskWebView);
    (*(code *)PTR__objc_release_00124188)(IVar1);
  }
  IVar1 = objc_stub::loadRequest_(_sSilentTaskWebView,*(undefined8 *)(param_1 + 0x28));
  return IVar1;
}

