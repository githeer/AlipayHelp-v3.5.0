
/* WARNING: Function: _objc_retainAutoreleasedReturnValue replaced with injection:
   _objc_retain_fixup */
/* WARNING: Function: _objc_storeStrong replaced with injection: _objc_store_fixup */
/* WARNING: Function: _objc_retainAutoreleaseReturnValue replaced with injection: _objc_retain_fixup
    */
/* Function Stack Size: 0x10 bytes */

void AntForestManager::feedManorChicken(ID param_1,SEL param_2)

{
  undefined *puVar1;
  bool bVar2;
  bool bVar3;
  ID IVar4;
  cfstringStruct *pcVar5;
  ID IVar6;
  dispatch_time_t dVar7;
  double extraout_d0;
  double extraout_d0_00;
  double extraout_d0_01;
  double extraout_d0_02;
  cfstringStruct *local_278;
  cfstringStruct *local_268;
  ID local_258;
  cfstringStruct *local_228;
  ID local_210;
  cfstringStruct *local_1a0;
  undefined *local_188;
  undefined4 local_180;
  undefined4 local_17c;
  code *local_178;
  undefined *local_170;
  undefined8 local_168;
  undefined *local_160;
  undefined4 local_158;
  undefined4 local_154;
  code *local_150;
  undefined *local_148;
  undefined8 local_140;
  undefined8 local_138;
  undefined8 local_130;
  undefined8 local_128;
  ID local_120;
  ID local_118;
  ID local_110;
  undefined8 local_108;
  ID local_100;
  ID local_f8;
  byte local_e9;
  ID local_e8;
  byte local_d9;
  ID local_d8;
  byte local_c9;
  ID local_c8;
  ID local_c0;
  byte local_b1;
  cfstringStruct *local_b0;
  byte local_a1;
  ID local_a0;
  byte local_91;
  ID local_90;
  byte local_81;
  ID local_80;
  long local_78;
  ID local_70;
  ID local_68;
  double local_60;
  undefined8 local_58;
  ID local_50;
  double local_40;
  ID local_38;
  SEL local_30;
  ID local_28;
  
  local_30 = param_2;
  local_28 = param_1;
  bVar3 = enableAutoManor(param_1);
  if ((bVar3 & 1) == 0) {
    return;
  }
  IVar4 = objc_stub::isManorChickenEating(local_28);
  if ((IVar4 & 1) != 0) {
    objc_stub::recordStage_(local_28,&cf__V__S_MRck_W_Nfe);
    return;
  }
  pcVar5 = (cfstringStruct *)objc_stub::lastManorFeedStatus(local_28);
  if (pcVar5 == (cfstringStruct *)0x0) {
    local_1a0 = &cf___;
  }
  else {
    local_1a0 = pcVar5;
  }
  local_38 = (*(code *)PTR__objc_retain_00124190)(local_1a0);
  (*(code *)PTR__objc_release_00124188)(pcVar5);
  IVar4 = NSDate::date((ID)PTR__OBJC_CLASS___NSDate_00141768);
  NSDate::timeIntervalSince1970(IVar4);
  (*(code *)PTR__objc_release_00124188)(IVar4);
  local_40 = extraout_d0;
  IVar4 = objc_stub::length(local_38);
  if (IVar4 == 0) {
    if (60.0 < local_40 - _feedManorChicken_lastUnknownStatusLog) {
      _feedManorChicken_lastUnknownStatusLog = local_40;
      objc_stub::recordStage_(local_28,&cf__V__gS0R__Ur_HQ7ReQ_WOo__g_kNbU);
    }
    objc_stub::enterManorFarm(local_28);
    return;
  }
  IVar6 = objc_stub::caseInsensitiveCompare_(local_38,&cf_HUNGRY);
  IVar4 = local_28;
  if (IVar6 != 0) {
    if (local_40 - _feedManorChicken_lastGateLog <= 60.0) {
      return;
    }
    _feedManorChicken_lastGateLog = local_40;
    IVar6 = NSString::stringWithFormat_((ID)PTR__OBJC_CLASS___NSString_001416d0,&cf__V__r_);
    objc_stub::recordStage_(IVar4);
    (*(code *)PTR__objc_release_00124188)(IVar6);
    return;
  }
  objc_stub::lastManorNextFeedTime(local_28);
  if ((0.0 < extraout_d0_00) &&
     (objc_stub::lastManorNextFeedTime(local_28), local_40 < extraout_d0_01 - 60.0)) {
    return;
  }
  local_50 = NSUserDefaults::standardUserDefaults((ID)PTR__OBJC_CLASS___NSUserDefaults_001416c8);
  local_58 = _getCurrentDateString();
  IVar4 = NSDate::date((ID)PTR__OBJC_CLASS___NSDate_00141768);
  NSDate::timeIntervalSince1970(IVar4);
  (*(code *)PTR__objc_release_00124188)(IVar4);
  local_60 = extraout_d0_02;
  IVar4 = objc_stub::stringForKey_(local_50,&cf_manorFeedDay);
  IVar6 = objc_stub::isEqualToString_(IVar4,local_58);
  (*(code *)PTR__objc_release_00124188)(IVar4);
  if ((IVar6 & 1) == 0) {
    objc_stub::setObject_forKey_(local_50,local_58,&cf_manorFeedDay);
    objc_stub::setInteger_forKey_(local_50,0,&cf_manorFeedCount);
    objc_stub::setInteger_forKey_(local_50,0,&cf_manorFeedIneffective);
  }
  if (local_60 - _feedManorChicken_lastFeedAttempt < 45.0) {
    return;
  }
  local_68 = objc_stub::integerForKey_(local_50,&cf_manorFeedCount);
  if (3 < (long)local_68) {
    if ((_feedManorChicken_sLoggedFeedLimit & 1) == 0) {
      _feedManorChicken_sLoggedFeedLimit = 1;
      objc_stub::recordStage_(local_28,&cf__VNebU_);
      return;
    }
    return;
  }
  local_70 = objc_stub::integerForKey_(local_50,local_68 - 4,&cf_manorFeedIneffective);
  if (1 < (long)local_70) {
    if ((_feedManorChicken_sLoggedFeedVoid & 1) == 0) {
      _feedManorChicken_sLoggedFeedVoid = 1;
      objc_stub::recordStage_(local_28,&cf__V_);
      return;
    }
    return;
  }
  IVar4 = objc_stub::manorBridge(local_28,local_70 - 2);
  local_81 = 0;
  local_91 = 0;
  local_a1 = 0;
  if (IVar4 == 0) {
LAB_00097bd4:
    local_210 = 0;
  }
  else {
    IVar6 = objc_stub::manorBridge(local_28);
    local_81 = 1;
    local_80 = IVar6;
    local_90 = objc_stub::jsBridge(local_28);
    local_91 = 1;
    if (IVar6 - local_90 == 0) goto LAB_00097bd4;
    local_210 = objc_stub::manorBridge(local_28,IVar6 - local_90);
    local_a1 = 1;
    local_a0 = local_210;
  }
  local_78 = (*(code *)PTR__objc_retain_00124190)(local_210);
  if ((local_a1 & 1) != 0) {
    (*(code *)PTR__objc_release_00124188)(local_a0);
  }
  if ((local_91 & 1) != 0) {
    (*(code *)PTR__objc_release_00124188)(local_90);
  }
  if ((local_81 & 1) != 0) {
    (*(code *)PTR__objc_release_00124188)(local_80);
  }
  (*(code *)PTR__objc_release_00124188)(IVar4);
  local_b1 = 0;
  bVar2 = false;
  if (local_78 != 0) {
    local_b0 = (cfstringStruct *)objc_stub::lastManorFarmId(local_28);
    local_b1 = 1;
    if (local_b0 == (cfstringStruct *)0x0) {
      local_228 = &cf___;
    }
    else {
      local_228 = local_b0;
    }
    IVar4 = objc_stub::length((ID)local_228);
    bVar2 = IVar4 == 0;
  }
  if ((local_b1 & 1) != 0) {
    (*(code *)PTR__objc_release_00124188)(local_b0);
  }
  if (bVar2) {
    objc_stub::recordStage_(local_28,&cfstringStruct_0012fd58);
    objc_stub::enterManorFarm(local_28);
    return;
  }
  _feedManorChicken_lastFeedAttempt = local_60;
  objc_stub::setInteger_forKey_(local_50,local_68 + 1,&cf_manorFeedCount);
  IVar4 = local_50;
  IVar6 = objc_stub::lastManorFoodStock(local_28);
  objc_stub::setInteger_forKey_(IVar4,IVar6,&cf_manorFeedStockBefore);
  objc_stub::closeManorTaskPanelOnWebView(local_28);
  objc_stub::recordStage_(local_28,&cf__Vck_WbU__1);
  IVar4 = objc_stub::manorBridge(local_28);
  local_c9 = 0;
  local_d9 = 0;
  local_e9 = 0;
  if (IVar4 != 0) {
    IVar6 = objc_stub::manorBridge(local_28);
    local_c9 = 1;
    local_c8 = IVar6;
    local_d8 = objc_stub::jsBridge(local_28);
    local_d9 = 1;
    if (IVar6 - local_d8 != 0) {
      local_258 = objc_stub::manorBridge(local_28,IVar6 - local_d8);
      local_e9 = 1;
      local_e8 = local_258;
      goto LAB_00097ec0;
    }
  }
  local_258 = 0;
LAB_00097ec0:
  local_c0 = (*(code *)PTR__objc_retain_00124190)(local_258);
  if ((local_e9 & 1) != 0) {
    (*(code *)PTR__objc_release_00124188)(local_e8);
  }
  if ((local_d9 & 1) != 0) {
    (*(code *)PTR__objc_release_00124188)(local_d8);
  }
  if ((local_c9 & 1) != 0) {
    (*(code *)PTR__objc_release_00124188)(local_c8);
  }
  (*(code *)PTR__objc_release_00124188)(IVar4);
  if (local_c0 != 0) {
    local_f8 = NSString::stringWithFormat_((ID)PTR__OBJC_CLASS___NSString_001416d0,&cf__ld);
    local_100 = getNumberRandom_((ID)PTR_AntForestManager_001416e8,0xf);
    pcVar5 = (cfstringStruct *)objc_stub::manorH5Url(local_28);
    if (pcVar5 == (cfstringStruct *)0x0) {
      local_268 = &cf_https___66666674_h5app_alipay_com_www_index_html;
    }
    else {
      local_268 = pcVar5;
    }
    local_108 = (*(code *)PTR__objc_retain_00124190)(local_268);
    (*(code *)PTR__objc_release_00124188)(pcVar5);
    pcVar5 = (cfstringStruct *)objc_stub::lastManorFarmId(local_28);
    if (pcVar5 == (cfstringStruct *)0x0) {
      local_278 = &cf___;
    }
    else {
      local_278 = pcVar5;
    }
    local_110 = (*(code *)PTR__objc_retain_00124190)(local_278);
    (*(code *)PTR__objc_release_00124188)(pcVar5);
    local_118 = NSString::stringWithFormat_
                          ((ID)PTR__OBJC_CLASS___NSString_001416d0,
                           &
                           cf____handlerName___rpc___data____operationType___com_alipay_antfarm_feedAnimal___showError__false__showLoading__false__requestData_____animalType___CHICK___canMock__true__farmId________requestType___NORMAL___sceneCode___ANTFARM___source___H5___version___1_8_2302070202_46_____getResponse__true___callbackId___rpc_________
                          );
    objc_stub::_doFlushMessageQueue_url_(local_c0,local_118,local_108);
    local_120 = objc_stub::myUserId(local_28);
    IVar4 = objc_stub::length(local_120);
    if ((IVar4 == 0) && (IVar6 = objc_stub::length(local_110), IVar4 = local_110, 2 < IVar6)) {
      IVar6 = objc_stub::length(local_110);
      IVar6 = objc_stub::substringFromIndex_(IVar4,IVar6 / 2);
      IVar4 = local_120;
      local_120 = IVar6;
      (*(code *)PTR__objc_release_00124188)(IVar4);
    }
    dVar7 = _dispatch_time(0,1200000000);
    puVar1 = PTR___dispatch_main_q_00124240;
    local_160 = PTR___NSConcreteStackBlock_00124210;
    local_158 = 0xc2000000;
    local_154 = 0;
    local_150 = ___36__AntForestManager_feedManorChicken__block_invoke;
    local_148 = &___block_descriptor_64_e8_32s40s48s56s_e5_v8__0l;
    local_140 = (*(code *)PTR__objc_retain_00124190)(local_110);
    local_138 = (*(code *)PTR__objc_retain_00124190)(local_120);
    local_130 = (*(code *)PTR__objc_retain_00124190)(local_c0);
    local_128 = (*(code *)PTR__objc_retain_00124190)(local_108);
    _dispatch_after(dVar7,puVar1,&local_160);
    (*(code *)PTR__objc_release_00124188)(puVar1);
    IVar4 = objc_stub::length(local_110);
    if (IVar4 == 0) {
      objc_stub::enterManorFarm(local_28);
    }
    local_128 = 0;
    local_130 = 0;
    local_138 = 0;
    local_140 = 0;
    local_120 = 0;
    local_118 = 0;
    local_110 = 0;
    local_108 = 0;
    local_100 = 0;
    local_f8 = 0;
  }
  dVar7 = _dispatch_time(0,300000000);
  puVar1 = PTR___dispatch_main_q_00124240;
  local_188 = PTR___NSConcreteStackBlock_00124210;
  local_180 = 0xc2000000;
  local_17c = 0;
  local_178 = ___36__AntForestManager_feedManorChicken__block_invoke_2;
  local_170 = &___block_descriptor_40_e8_32s_e5_v8__0l;
  local_168 = (*(code *)PTR__objc_retain_00124190)(local_28);
  _dispatch_after(dVar7,puVar1,&local_188);
  (*(code *)PTR__objc_release_00124188)(puVar1);
  return;
}

