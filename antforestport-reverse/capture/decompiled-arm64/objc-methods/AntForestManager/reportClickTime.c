
/* WARNING: Function: _objc_retainAutoreleasedReturnValue replaced with injection:
   _objc_retain_fixup */
/* WARNING: Function: _objc_storeStrong replaced with injection: _objc_store_fixup */
/* Function Stack Size: 0x10 bytes */

void AntForestManager::reportClickTime(ID param_1,SEL param_2)

{
  undefined *self;
  ID IVar1;
  ID IVar2;
  ID IVar3;
  
  self = PTR__OBJC_CLASS___NSString_001416d0;
  IVar1 = NSDate::date((ID)PTR__OBJC_CLASS___NSDate_00141768);
  NSDate::timeIntervalSince1970(IVar1);
  NSString::stringWithFormat_((ID)self,&cf__ld);
  (*(code *)PTR__objc_release_00124188)(IVar1);
  getNumberRandom_((ID)PTR_AntForestManager_001416e8,0xf);
  IVar1 = NSString::stringWithFormat_
                    ((ID)PTR__OBJC_CLASS___NSString_001416d0,
                     &
                     cf____handlerName___reportClickTime___data______callbackId___reportClickTime_________
                    );
  IVar2 = NSString::stringWithFormat_
                    ((ID)PTR__OBJC_CLASS___NSString_001416d0,
                     &
                     cf_https___render_alipay_com_p_yuyan_180020010001247580_home_html_caprMode_sync___webview_options___bc__3D3194732
                    );
  IVar3 = jsBridge(param_1);
  (*(code *)PTR__objc_release_00124188)();
  if (IVar3 != 0) {
    IVar3 = jsBridge(param_1);
    objc_stub::_doFlushMessageQueue_url_(IVar3,IVar1,IVar2);
    (*(code *)PTR__objc_release_00124188)(IVar3);
  }
  return;
}

