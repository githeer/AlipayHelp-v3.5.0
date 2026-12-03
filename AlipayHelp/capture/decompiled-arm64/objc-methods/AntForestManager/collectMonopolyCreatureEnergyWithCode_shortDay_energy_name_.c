
/* WARNING: Function: _objc_storeStrong replaced with injection: _objc_store_fixup */
/* WARNING: Function: _objc_retainAutoreleasedReturnValue replaced with injection:
   _objc_retain_fixup */
/* WARNING: Restarted to delay deadcode elimination for space: ram */
/* Function Stack Size: 0x30 bytes */

void AntForestManager::collectMonopolyCreatureEnergyWithCode_shortDay_energy_name_
               (ID param_1,SEL param_2,ID param_3,ID param_4,long_long param_5,ID param_6)

{
  undefined *self;
  bool bVar1;
  ID IVar2;
  ID IVar3;
  ID IVar4;
  undefined8 uVar5;
  double extraout_d0;
  double extraout_d0_00;
  double extraout_d0_01;
  cfstringStruct *local_170;
  cfstringStruct *local_110;
  cfstringStruct *local_108;
  bool local_a9;
  cfstringStruct *local_a8;
  
  IVar2 = jsBridge(param_1);
  (*(code *)PTR__objc_release_00124188)();
  if (IVar2 != 0) {
    IVar2 = objc_stub::length(param_3);
    if (IVar2 == 0) {
      local_108 = &cf_hongshandongwuyuan_dani;
    }
    else {
      local_108 = (cfstringStruct *)param_3;
    }
    IVar2 = (*(code *)PTR__objc_retain_00124190)(local_108);
    IVar3 = objc_stub::length(param_6);
    if (IVar3 == 0) {
      local_110 = &cf__bO4O;
    }
    else {
      local_110 = (cfstringStruct *)param_6;
    }
    IVar3 = (*(code *)PTR__objc_retain_00124190)(local_110);
    bVar1 = isAnimalEnergyCollectedTodayForCode_name_(param_1,IVar2,IVar3);
    if ((bVar1 & 1) == 0) {
      IVar2 = (*(code *)PTR__objc_retain_00124190)(param_4);
      IVar3 = objc_stub::length(IVar2);
      if (IVar3 == 0) {
        IVar3 = _objc_alloc_init(PTR__OBJC_CLASS___NSDateFormatter_00141728);
        NSDateFormatter::setDateFormat_(IVar3,&cf_yyyyMMdd);
        IVar4 = NSDate::dateWithTimeIntervalSinceNow_
                          ((ID)PTR__OBJC_CLASS___NSDate_00141768,0xc0f5180000000000);
        NSDateFormatter::stringFromDate_(IVar3);
        (*(code *)PTR__objc_release_00124188)(IVar2);
        (*(code *)PTR__objc_release_00124188)(IVar4);
      }
      IVar2 = NSString::stringWithFormat_((ID)PTR__OBJC_CLASS___NSString_001416d0,&cf______);
      IVar3 = NSDate::date((ID)PTR__OBJC_CLASS___NSDate_00141768);
      NSDate::timeIntervalSince1970(IVar3);
      (*(code *)PTR__objc_release_00124188)(IVar3);
      IVar3 = objc_stub::objectForKeyedSubscript_(_lastAnimalCollectAttemptTimes,IVar2);
      if ((IVar3 == 0) || (objc_stub::doubleValue(IVar3), 30.0 <= extraout_d0_00 - extraout_d0_01))
      {
        IVar3 = NSNumber::numberWithDouble_((ID)PTR__OBJC_CLASS___NSNumber_001417d0,extraout_d0_00);
        objc_stub::setObject_forKeyedSubscript_(_lastAnimalCollectAttemptTimes,IVar3,IVar2);
        (*(code *)PTR__objc_release_00124188)(IVar3);
        if ((long)param_5 < 1) {
          local_170 = &cf___;
        }
        else {
          local_170 = (cfstringStruct *)
                      NSString::stringWithFormat_((ID)PTR__OBJC_CLASS___NSString_001416d0,&::cf__);
          local_a8 = local_170;
        }
        local_a9 = (long)param_5 >= 1;
        (*(code *)PTR__objc_retain_00124190)(local_170);
        if (local_a9) {
          (*(code *)PTR__objc_release_00124188)(local_a8);
        }
        IVar2 = NSString::stringWithFormat_
                          ((ID)PTR__OBJC_CLASS___NSString_001416d0,&cf_Ob0W_bck_W_eNgcS6eS_);
        recordStage_(param_1,IVar2);
        (*(code *)PTR__objc_release_00124188)(IVar2);
        IVar2 = NSUUID::UUID((ID)PTR__OBJC_CLASS___NSUUID_00141900);
        NSUUID::UUIDString(IVar2);
        (*(code *)PTR__objc_release_00124188)(IVar2);
        self = PTR__OBJC_CLASS___NSString_001416d0;
        IVar2 = NSDate::date((ID)PTR__OBJC_CLASS___NSDate_00141768);
        NSDate::timeIntervalSince1970(IVar2);
        NSString::stringWithFormat_((ID)self,&cf__ld);
        (*(code *)PTR__objc_release_00124188)(IVar2);
        getNumberRandom_((ID)PTR_AntForestManager_001416e8,0xf);
        uVar5 = (*(code *)PTR__objc_retain_00124190)
                          (&
                           cf_https___render_alipay_com_p_yuyan_180020010001247580_home_html_caprMode_sync___webview_options___bc_3D3194732
                          );
        IVar2 = NSString::stringWithFormat_
                          ((ID)PTR__OBJC_CLASS___NSString_001416d0,
                           &
                           cf____handlerName___rpc___data____operationType___alipay_antisle_monopoly_h5_collectMonopolyCreatureEnergy___showError__false__showLoading__false__headers____source___chInfo_ch_appcenter__chsub_9patch___ags_source___chInfo_ch_appcenter__chsub_9patch____requestData_____uniqueId________creatureCode________shortDay________version___20260623_____getResponse__true___callbackId___rpc_________
                          );
        IVar3 = jsBridge(param_1);
        objc_stub::_doFlushMessageQueue_url_(IVar3,IVar2,uVar5);
        (*(code *)PTR__objc_release_00124188)(IVar3);
      }
    }
    else {
      IVar2 = NSDate::date((ID)PTR__OBJC_CLASS___NSDate_00141768);
      NSDate::timeIntervalSince1970(IVar2);
      (*(code *)PTR__objc_release_00124188)(IVar2);
      if (300.0 < extraout_d0 -
                  _collectMonopolyCreatureEnergyWithCode_shortDay_energy_name__lastAnimalSkipLogTime
         ) {
        _collectMonopolyCreatureEnergyWithCode_shortDay_energy_name__lastAnimalSkipLogTime =
             extraout_d0;
        IVar2 = NSString::stringWithFormat_((ID)PTR__OBJC_CLASS___NSString_001416d0,&cf_Ob0W_b_);
        recordStage_(param_1,IVar2);
        (*(code *)PTR__objc_release_00124188)(IVar2);
      }
    }
  }
  return;
}

