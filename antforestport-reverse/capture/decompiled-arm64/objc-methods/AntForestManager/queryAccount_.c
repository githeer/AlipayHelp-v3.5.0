
/* WARNING: Function: _objc_storeStrong replaced with injection: _objc_store_fixup */
/* WARNING: Function: _objc_retainAutoreleasedReturnValue replaced with injection:
   _objc_retain_fixup */
/* Function Stack Size: 0x18 bytes */

void AntForestManager::queryAccount_(ID param_1,SEL param_2,ID param_3)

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
  getNumberRandom_((ID)PTR_AntForestManager_001416e8,0x10);
  IVar1 = NSString::stringWithFormat_
                    ((ID)PTR__OBJC_CLASS___NSString_001416d0,
                     &
                     cf____handlerName___APSocialNebulaPlugin_queryExistingAccounts___data____uids_________callbackId___APSocialNebulaPlugin_queryExistingAccounts_________
                    );
  IVar2 = (*(code *)PTR__objc_retain_00124190)
                    (&cf_https___render_alipay_com_p_yuyan_180020010001247580_home_html);
  IVar3 = jsBridge(param_1);
  (*(code *)PTR__objc_release_00124188)();
  if (IVar3 != 0) {
    IVar3 = jsBridge(param_1);
    safeFlushBridge_message_url_(param_1,IVar3,IVar1,IVar2);
    (*(code *)PTR__objc_release_00124188)(IVar3);
  }
  return;
}

