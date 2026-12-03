
/* WARNING: Function: _objc_retainAutoreleasedReturnValue replaced with injection:
   _objc_retain_fixup */
/* WARNING: Function: _objc_storeStrong replaced with injection: _objc_store_fixup */
/* WARNING: Restarted to delay deadcode elimination for space: ram */
/* Function Stack Size: 0x10 bytes */

void AntForestManager::queryUsingCreatureInfo(ID param_1,SEL param_2)

{
  bool bVar1;
  bool bVar2;
  bool bVar3;
  undefined *self;
  bool bVar4;
  ID IVar5;
  ID IVar6;
  undefined8 uVar7;
  double extraout_d0;
  cfstringStruct *local_e0;
  cfstringStruct *local_c8;
  cfstringStruct *local_68;
  ID local_58;
  cfstringStruct *local_48;
  
  IVar5 = jsBridge(param_1);
  (*(code *)PTR__objc_release_00124188)();
  if ((IVar5 != 0) &&
     (bVar4 = isAnimalEnergyCollectedTodayForCode_name_(param_1,0,0), (bVar4 & 1) == 0)) {
    IVar5 = NSDate::date((ID)PTR__OBJC_CLASS___NSDate_00141768);
    NSDate::timeIntervalSince1970(IVar5);
    (*(code *)PTR__objc_release_00124188)(IVar5);
    if (30.0 <= extraout_d0 - _queryUsingCreatureInfo_lastQueryCreatureTime) {
      _queryUsingCreatureInfo_lastQueryCreatureTime = extraout_d0;
      IVar5 = myUserId(param_1);
      IVar6 = objc_stub::length(IVar5);
      bVar3 = false;
      bVar2 = false;
      bVar1 = false;
      if (IVar6 == 0) {
        local_58 = NSUserDefaults::standardUserDefaults
                             ((ID)PTR__OBJC_CLASS___NSUserDefaults_001416c8);
        bVar2 = true;
        local_68 = (cfstringStruct *)NSUserDefaults::stringForKey_(local_58,&cf_lastKnownUserId);
        bVar1 = true;
        if (local_68 == (cfstringStruct *)0x0) {
          local_e0 = &cf___;
        }
        else {
          local_e0 = local_68;
        }
        local_c8 = local_e0;
      }
      else {
        local_c8 = (cfstringStruct *)myUserId(param_1);
        bVar3 = true;
        local_48 = local_c8;
      }
      (*(code *)PTR__objc_retain_00124190)(local_c8);
      if (bVar1) {
        (*(code *)PTR__objc_release_00124188)(local_68);
      }
      if (bVar2) {
        (*(code *)PTR__objc_release_00124188)(local_58);
      }
      if (bVar3) {
        (*(code *)PTR__objc_release_00124188)(local_48);
      }
      (*(code *)PTR__objc_release_00124188)(IVar5);
      IVar5 = NSUUID::UUID((ID)PTR__OBJC_CLASS___NSUUID_00141900);
      NSUUID::UUIDString(IVar5);
      (*(code *)PTR__objc_release_00124188)(IVar5);
      self = PTR__OBJC_CLASS___NSString_001416d0;
      IVar5 = NSDate::date((ID)PTR__OBJC_CLASS___NSDate_00141768);
      NSDate::timeIntervalSince1970(IVar5);
      NSString::stringWithFormat_((ID)self,&cf__ld);
      (*(code *)PTR__objc_release_00124188)(IVar5);
      getNumberRandom_((ID)PTR_AntForestManager_001416e8,0xf);
      uVar7 = (*(code *)PTR__objc_retain_00124190)
                        (&
                         cf_https___render_alipay_com_p_yuyan_180020010001247580_home_html_caprMode_sync___webview_options___bc_3D3194732
                        );
      IVar5 = NSString::stringWithFormat_
                        ((ID)PTR__OBJC_CLASS___NSString_001416d0,
                         &
                         cf____handlerName___rpc___data____operationType___alipay_antisle_monopoly_h5_queryUsingCreatureInfo___showError__false__showLoading__false__headers____source___chInfo_ch_appcenter__chsub_9patch___ags_source___chInfo_ch_appcenter__chsub_9patch____requestData_____uniqueId________targetUserId________version___20260623_____getResponse__true___callbackId___rpc_________
                        );
      IVar6 = jsBridge(param_1);
      objc_stub::_doFlushMessageQueue_url_(IVar6,IVar5,uVar7);
      (*(code *)PTR__objc_release_00124188)(IVar6);
    }
  }
  return;
}

