
/* WARNING: Function: _objc_storeStrong replaced with injection: _objc_store_fixup */
/* WARNING: Function: _objc_retainAutoreleasedReturnValue replaced with injection:
   _objc_retain_fixup */
/* WARNING: Function: _objc_retainAutoreleaseReturnValue replaced with injection: _objc_retain_fixup
    */
/* WARNING: Restarted to delay deadcode elimination for space: ram */
/* Function Stack Size: 0x3c bytes */

void AntForestManager::receiveAnimalEnergyWithPropId_propType_animalId_energy_name_isCollected_
               (ID param_1,SEL param_2,ID param_3,ID param_4,ID param_5,long_long param_6,ID param_7
               ,bool param_8)

{
  undefined *puVar1;
  bool bVar2;
  bool bVar3;
  ID IVar4;
  ID IVar5;
  dispatch_time_t dVar6;
  undefined8 uVar7;
  double extraout_d0;
  double extraout_d0_00;
  cfstringStruct *local_1c0;
  cfstringStruct *local_1b8;
  cfstringStruct *local_1b0;
  cfstringStruct *local_1a8;
  cfstringStruct *local_198;
  cfstringStruct *local_188;
  undefined *local_110;
  undefined4 local_108;
  undefined4 local_104;
  code *local_100;
  undefined *local_f8;
  undefined8 local_f0;
  undefined8 local_e8;
  undefined8 local_e0;
  undefined1 auStack_d8 [8];
  long_long local_d0;
  undefined1 auStack_c8 [8];
  ID local_c0;
  ID local_b8;
  ID local_b0;
  undefined8 local_98;
  undefined8 local_90;
  ID local_88;
  cfstringStruct *local_80;
  cfstringStruct *local_78;
  byte local_69;
  ID local_68;
  byte local_59;
  cfstringStruct *local_58;
  long_long local_50;
  cfstringStruct *local_48;
  cfstringStruct *local_40;
  cfstringStruct *local_38;
  SEL local_30;
  ID local_28;
  
  local_59 = (byte)param_8;
  local_58 = (cfstringStruct *)param_7;
  local_50 = param_6;
  local_48 = (cfstringStruct *)param_5;
  local_40 = (cfstringStruct *)param_4;
  local_38 = (cfstringStruct *)param_3;
  local_30 = param_2;
  local_28 = param_1;
  bVar3 = enableAutoCollect(param_1);
  local_69 = 0;
  if (((bVar3 & 1) == 0) && (IVar4 = objc_stub::enableSelfCollect(local_28), (IVar4 & 1) == 0)) {
    IVar4 = objc_stub::enableAutoPatrolNew(local_28);
    bVar2 = true;
    if ((IVar4 & 1) == 0) goto LAB_00057498;
  }
  local_68 = objc_stub::jsBridge(local_28);
  local_69 = 1;
  bVar2 = local_68 == 0;
LAB_00057498:
  if ((local_69 & 1) != 0) {
    (*(code *)PTR__objc_release_00124188)(local_68);
  }
  if (!bVar2) {
    if (local_40 == (cfstringStruct *)0x0) {
      local_188 = &cf___;
    }
    else {
      local_188 = local_40;
    }
    local_78 = (cfstringStruct *)(*(code *)PTR__objc_retain_00124190)(local_188);
    if (local_48 == (cfstringStruct *)0x0) {
      local_198 = &cf___;
    }
    else {
      local_198 = local_48;
    }
    local_80 = (cfstringStruct *)(*(code *)PTR__objc_retain_00124190)(local_198);
    if (local_38 == (cfstringStruct *)0x0) {
      local_1a8 = &cf___;
    }
    else {
      local_1a8 = local_38;
    }
    local_88 = (*(code *)PTR__objc_retain_00124190)(local_1a8);
    IVar4 = objc_stub::length((ID)local_58);
    if (IVar4 == 0) {
      local_1b0 = &cf__bO4O;
    }
    else {
      local_1b0 = local_58;
    }
    local_90 = (*(code *)PTR__objc_retain_00124190)(local_1b0);
    IVar4 = objc_stub::length((ID)local_80);
    if (IVar4 == 0) {
      IVar4 = objc_stub::length((ID)local_78);
      if (IVar4 == 0) {
        local_1c0 = &cf_hongshandongwuyuan_dani;
      }
      else {
        local_1c0 = local_78;
      }
      local_1b8 = local_1c0;
    }
    else {
      local_1b8 = local_80;
    }
    local_98 = (*(code *)PTR__objc_retain_00124190)(local_1b8);
    if (((local_59 & 1) == 0) &&
       (IVar4 = objc_stub::isAnimalEnergyCollectedTodayForCode_name_(local_28,local_98,local_90),
       (IVar4 & 1) == 0)) {
      IVar4 = NSDate::date((ID)PTR__OBJC_CLASS___NSDate_00141768);
      NSDate::timeIntervalSince1970(IVar4);
      (*(code *)PTR__objc_release_00124188)(IVar4);
      if (10.0 <= extraout_d0_00 -
                  _receiveAnimalEnergyWithPropId_propType_animalId_energy_name_isCollected__sLastAnimalAttemptTime
         ) {
        _receiveAnimalEnergyWithPropId_propType_animalId_energy_name_isCollected__sLastAnimalAttemptTime
             = extraout_d0_00;
        local_b0 = _objc_alloc_init(PTR__OBJC_CLASS___NSDateFormatter_00141728);
        NSDateFormatter::setDateFormat_(local_b0,&cf_yyyyMMdd);
        IVar4 = local_b0;
        IVar5 = NSDate::dateWithTimeIntervalSinceNow_
                          ((ID)PTR__OBJC_CLASS___NSDate_00141768,0xc0f5180000000000);
        local_b8 = objc_stub::stringFromDate_(IVar4);
        (*(code *)PTR__objc_release_00124188)(IVar5);
        IVar4 = local_b0;
        IVar5 = NSDate::date((ID)PTR__OBJC_CLASS___NSDate_00141768);
        local_c0 = objc_stub::stringFromDate_(IVar4);
        (*(code *)PTR__objc_release_00124188)(IVar5);
        objc_stub::collectMonopolyCreatureEnergyWithCode_shortDay_energy_name_
                  (local_28,local_98,local_b8,local_50,local_90);
        _objc_initWeak(auStack_c8,local_28);
        dVar6 = _dispatch_time(0,1000000000);
        puVar1 = PTR___dispatch_main_q_00124240;
        local_110 = PTR___NSConcreteStackBlock_00124210;
        local_108 = 0xc2000000;
        local_104 = 0;
        local_100 = 
        ___92__AntForestManager_receiveAnimalEnergyWithPropId_propType_animalId_energy_name_isCollected___block_invoke
        ;
        local_f8 = &___block_descriptor_72_e8_32s40s48s56w_e5_v8__0l;
        _objc_copyWeak(auStack_d8,auStack_c8);
        local_f0 = (*(code *)PTR__objc_retain_00124190)(local_98);
        local_e8 = (*(code *)PTR__objc_retain_00124190)(local_90);
        local_e0 = (*(code *)PTR__objc_retain_00124190)(local_c0);
        local_d0 = local_50;
        _dispatch_after(dVar6,puVar1,&local_110);
        (*(code *)PTR__objc_release_00124188)(puVar1);
        IVar4 = objc_stub::length(local_88);
        if ((IVar4 != 0) &&
           (IVar4 = objc_stub::isEqualToString_(local_88,local_98),
           puVar1 = PTR__OBJC_CLASS___NSString_001416d0, (IVar4 & 1) == 0)) {
          IVar4 = NSDate::date((ID)PTR__OBJC_CLASS___NSDate_00141768);
          NSDate::timeIntervalSince1970(IVar4);
          NSString::stringWithFormat_((ID)puVar1,&cf__ld);
          (*(code *)PTR__objc_release_00124188)(IVar4);
          getNumberRandom_((ID)PTR_AntForestManager_001416e8,0xf);
          uVar7 = (*(code *)PTR__objc_retain_00124190)
                            (&
                             cf_https___render_alipay_com_p_yuyan_180020010001247580_home_html_caprMode_sync___webview_options___bc_3D3194732
                            );
          IVar4 = NSString::stringWithFormat_
                            ((ID)PTR__OBJC_CLASS___NSString_001416d0,
                             &
                             cf____handlerName___rpc___data____operationType___alipay_antforest_forest_h5_collectAnimalRobEnergy___showError__false__showLoading__false__headers____source___chInfo_ch_appcenter__chsub_9patch___ags_source___chInfo_ch_appcenter__chsub_9patch____requestData_____propId________propType________shortDay________version___20240322_____getResponse__true___callbackId___rpc_________
                            );
          IVar5 = objc_stub::jsBridge(local_28);
          objc_stub::_doFlushMessageQueue_url_(IVar5,IVar4,uVar7);
          (*(code *)PTR__objc_release_00124188)(IVar5);
        }
        local_e0 = 0;
        local_e8 = 0;
        local_f0 = 0;
        _objc_destroyWeak(auStack_d8);
        _objc_destroyWeak(auStack_c8);
      }
    }
    else {
      objc_stub::markAnimalEnergyCollectedTodayForCode_name_reason_
                (local_28,local_98,local_90,&cf_eQSbSS_6eS);
      IVar4 = NSDate::date((ID)PTR__OBJC_CLASS___NSDate_00141768);
      NSDate::timeIntervalSince1970(IVar4);
      (*(code *)PTR__objc_release_00124188)(IVar4);
      IVar4 = local_28;
      if (300.0 < extraout_d0 -
                  _receiveAnimalEnergyWithPropId_propType_animalId_energy_name_isCollected__lastAnimalNoEnergyLogTime
         ) {
        _receiveAnimalEnergyWithPropId_propType_animalId_energy_name_isCollected__lastAnimalNoEnergyLogTime
             = extraout_d0;
        IVar5 = NSString::stringWithFormat_((ID)PTR__OBJC_CLASS___NSString_001416d0,&cf_Ob0W_b_);
        objc_stub::recordStage_(IVar4);
        (*(code *)PTR__objc_release_00124188)(IVar5);
      }
    }
  }
  return;
}

