
/* WARNING: Function: _objc_storeStrong replaced with injection: _objc_store_fixup */
/* WARNING: Function: _objc_retainAutoreleasedReturnValue replaced with injection:
   _objc_retain_fixup */
/* Function Stack Size: 0x20 bytes */

void AntForestManager::signVitalityTask_sceneCode_(ID param_1,SEL param_2,ID param_3,ID param_4)

{
  bool bVar1;
  bool bVar2;
  bool bVar3;
  bool bVar4;
  bool bVar5;
  undefined *puVar6;
  bool bVar7;
  ID IVar8;
  ID IVar9;
  ID self;
  ID IVar10;
  undefined8 uVar11;
  ID IVar12;
  cfstringStruct *local_308;
  cfstringStruct *local_2e8;
  cfstringStruct *local_2d0;
  cfstringStruct *local_2c8;
  ID local_2c0;
  cfstringStruct *local_298;
  cfstringStruct *local_280;
  ID local_270;
  ID local_260;
  ID local_250;
  ID local_240;
  ID local_230;
  ID local_220;
  ID local_210;
  bool local_1a9;
  cfstringStruct *local_1a8;
  ID local_170;
  cfstringStruct *local_150;
  ID local_140;
  cfstringStruct *local_130;
  ID local_118;
  ID local_108;
  ID local_f8;
  ID local_e8;
  ID local_d8;
  ID local_c8;
  ID local_b0;
  ID local_70;
  cfstringStruct *local_68;
  cfstringStruct *local_60;
  cfstringStruct *local_58;
  cfstringStruct *local_50;
  cfstringStruct *local_48;
  undefined8 local_40;
  cfstringStruct *local_38;
  cfstringStruct *local_30;
  long local_28;
  
  local_28 = *(long *)PTR____stack_chk_guard_00124230;
  probeAndRestoreBridges(param_1);
  IVar8 = rewardTaskBridge(param_1);
  bVar7 = false;
  if (IVar8 == 0) {
    IVar9 = jsBridge(param_1);
    bVar7 = IVar9 != 0;
    (*(code *)PTR__objc_release_00124188)(IVar9);
  }
  (*(code *)PTR__objc_release_00124188)(IVar8);
  if (bVar7) {
    IVar8 = jsBridge(param_1);
    setRewardTaskBridge_(param_1,IVar8);
    (*(code *)PTR__objc_release_00124188)(IVar8);
  }
  IVar8 = jsBridge(param_1);
  if (IVar8 == 0) {
    local_210 = rewardTaskBridge(param_1);
    local_b0 = local_210;
  }
  else {
    local_210 = IVar8;
  }
  IVar9 = (*(code *)PTR__objc_retain_00124190)(local_210);
  if (IVar8 == 0) {
    (*(code *)PTR__objc_release_00124188)(local_b0);
  }
  (*(code *)PTR__objc_release_00124188)(IVar8);
  IVar8 = rewardTaskBridge(param_1);
  bVar5 = false;
  bVar4 = false;
  bVar3 = false;
  bVar2 = false;
  bVar1 = false;
  bVar7 = false;
  if (IVar8 == 0) {
    local_c8 = jsBridge(param_1);
    bVar5 = true;
    if (local_c8 == 0) {
      local_d8 = oceanBridge(param_1);
      bVar4 = true;
      if (local_d8 == 0) {
        local_e8 = aiFishBridge(param_1);
        bVar3 = true;
        if (local_e8 == 0) {
          local_f8 = farmBridge(param_1);
          bVar2 = true;
          if (local_f8 == 0) {
            local_108 = monopolyBridge(param_1);
            bVar1 = true;
            bVar7 = local_108 == 0;
            if (bVar7) {
              local_270 = lotteryBridge(param_1);
              local_118 = local_270;
            }
            else {
              local_270 = local_108;
            }
            local_260 = local_270;
          }
          else {
            local_260 = local_f8;
          }
          local_250 = local_260;
        }
        else {
          local_250 = local_e8;
        }
        local_240 = local_250;
      }
      else {
        local_240 = local_d8;
      }
      local_230 = local_240;
    }
    else {
      local_230 = local_c8;
    }
    local_220 = local_230;
  }
  else {
    local_220 = IVar8;
  }
  self = (*(code *)PTR__objc_retain_00124190)(local_220);
  if (bVar7) {
    (*(code *)PTR__objc_release_00124188)(local_118);
  }
  if (bVar1) {
    (*(code *)PTR__objc_release_00124188)(local_108);
  }
  if (bVar2) {
    (*(code *)PTR__objc_release_00124188)(local_f8);
  }
  if (bVar3) {
    (*(code *)PTR__objc_release_00124188)(local_e8);
  }
  if (bVar4) {
    (*(code *)PTR__objc_release_00124188)(local_d8);
  }
  if (bVar5) {
    (*(code *)PTR__objc_release_00124188)(local_c8);
  }
  (*(code *)PTR__objc_release_00124188)(IVar8);
  if ((IVar9 == 0) && (self == 0)) goto LAB_00067074;
  setLastRpcOperationType_(param_1,0x12d298);
  IVar8 = myUserId(param_1);
  IVar10 = objc_stub::length(IVar8);
  bVar2 = false;
  bVar1 = false;
  bVar7 = false;
  if (IVar10 == 0) {
    local_140 = NSUserDefaults::standardUserDefaults((ID)PTR__OBJC_CLASS___NSUserDefaults_001416c8);
    bVar1 = true;
    local_150 = (cfstringStruct *)NSUserDefaults::stringForKey_(local_140,&cf_lastKnownUserId);
    bVar7 = true;
    if (local_150 == (cfstringStruct *)0x0) {
      local_298 = &cf___;
    }
    else {
      local_298 = local_150;
    }
    local_280 = local_298;
  }
  else {
    local_280 = (cfstringStruct *)myUserId(param_1);
    bVar2 = true;
    local_130 = local_280;
  }
  local_2e8 = (cfstringStruct *)(*(code *)PTR__objc_retain_00124190)(local_280);
  if (bVar7) {
    (*(code *)PTR__objc_release_00124188)(local_150);
  }
  if (bVar1) {
    (*(code *)PTR__objc_release_00124188)(local_140);
  }
  if (bVar2) {
    (*(code *)PTR__objc_release_00124188)(local_130);
  }
  (*(code *)PTR__objc_release_00124188)(IVar8);
  puVar6 = PTR__OBJC_CLASS___NSString_001416d0;
  IVar8 = NSDate::date((ID)PTR__OBJC_CLASS___NSDate_00141768);
  NSDate::timeIntervalSince1970(IVar8);
  NSString::stringWithFormat_((ID)puVar6,&cf__ld);
  (*(code *)PTR__objc_release_00124188)(IVar8);
  getNumberRandom_((ID)PTR_AntForestManager_001416e8,0xf);
  local_170 = (*(code *)PTR__objc_retain_00124190)
                        (&cf_https___render_alipay_com_p_yuyan_180020010001247580_home_html);
  if (IVar9 == 0) {
    local_2c0 = self;
  }
  else {
    local_2c0 = IVar9;
  }
  IVar8 = effectiveUrlForBridge_(param_1,local_2c0);
  IVar10 = objc_stub::length(IVar8);
  if (IVar10 != 0) {
    IVar10 = objc_stub::containsString_(IVar8,&cf_180020010001247580);
    if (((IVar10 & 1) == 0) &&
       (IVar10 = objc_stub::containsString_(IVar8,&cf_60000002), (IVar10 & 1) == 0)) {
      IVar10 = objc_stub::containsString_(IVar8,&cf_home_html);
      if ((IVar10 & 1) == 0) goto LAB_00066a24;
    }
    local_170 = IVar8;
  }
LAB_00066a24:
  IVar8 = objc_stub::length(param_4);
  if (IVar8 == 0) {
    local_2c8 = &cf_ANTFOREST_ENERGY_TASK_SIGN;
  }
  else {
    local_2c8 = (cfstringStruct *)param_4;
  }
  uVar11 = (*(code *)PTR__objc_retain_00124190)(local_2c8);
  IVar8 = objc_stub::length(param_3);
  if (IVar8 == 0) {
    local_2d0 = &cf___;
  }
  else {
    local_2d0 = (cfstringStruct *)param_3;
  }
  IVar8 = (*(code *)PTR__objc_retain_00124190)(local_2d0);
  puVar6 = PTR__OBJC_CLASS___NSMutableDictionary_00141868;
  local_68 = &cf_source;
  local_48 = &cf_ANTFOREST;
  local_60 = &cf_sceneCode;
  local_58 = &cf_requestType;
  local_38 = &cf_rpc;
  local_50 = &cf_userId;
  if (local_2e8 == (cfstringStruct *)0x0) {
    local_2e8 = &cf___;
  }
  local_30 = local_2e8;
  local_40 = uVar11;
  IVar10 = NSDictionary::dictionaryWithObjects_forKeys_count_
                     ((ID)PTR__OBJC_CLASS___NSDictionary_00141748,&local_48,&local_68,4);
  IVar12 = NSMutableDictionary::dictionaryWithDictionary_((ID)puVar6);
  (*(code *)PTR__objc_release_00124188)(IVar10);
  IVar10 = objc_stub::length(IVar8);
  if (IVar10 != 0) {
    NSMutableDictionary::setObject_forKeyedSubscript_(IVar12,IVar8,&cf_entityId);
  }
  puVar6 = PTR__OBJC_CLASS___NSJSONSerialization_001418c8;
  local_70 = IVar12;
  IVar10 = NSArray::arrayWithObjects_count_((ID)PTR__OBJC_CLASS___NSArray_001416f8,&local_70,1);
  IVar12 = NSJSONSerialization::dataWithJSONObject_options_error_((ID)puVar6,IVar10,0,0);
  (*(code *)PTR__objc_release_00124188)(IVar10);
  if (IVar12 == 0) {
    local_308 = &cf___;
  }
  else {
    IVar10 = _objc_alloc(PTR__OBJC_CLASS___NSString_001416d0);
    local_308 = (cfstringStruct *)NSString::initWithData_encoding_(IVar10,IVar12,4);
    local_1a8 = local_308;
  }
  local_1a9 = IVar12 != 0;
  IVar10 = (*(code *)PTR__objc_retain_00124190)(local_308);
  if (local_1a9) {
    (*(code *)PTR__objc_release_00124188)(local_1a8);
  }
  IVar10 = objc_stub::length(IVar10);
  if (IVar10 != 0) {
    IVar10 = NSString::stringWithFormat_
                       ((ID)PTR__OBJC_CLASS___NSString_001416d0,
                        &
                        cf____handlerName___rpc___data____operationType___com_alipay_antiep_sign___showError__false__showLoading__false__headers____source___chInfo_ch_appcenter__chsub_9patch___ags_source___chInfo_ch_appcenter__chsub_9patch____requestData______getResponse__true___callbackId___rpc_________
                       );
    objc_stub::_doFlushMessageQueue_url_(IVar9,IVar10,local_170);
    if ((self != 0) && (self - IVar9 != 0)) {
      objc_stub::_doFlushMessageQueue_url_(self,self - IVar9,IVar10,local_170);
    }
  }
  IVar10 = NSString::stringWithFormat_
                     ((ID)PTR__OBJC_CLASS___NSString_001416d0,
                      &
                      cf____handlerName___rpc___data____operationType___com_alipay_antiep_sign___showError__false__showLoading__false__headers____source___chInfo_ch_appcenter__chsub_9patch___ags_source___chInfo_ch_appcenter__chsub_9patch____requestData_____source___ANTFOREST___sceneCode___ANTFOREST_LIANXU_SIGN_2025___requestType___rpc___userId__________getResponse__true___callbackId___rpc_______lx___
                     );
  objc_stub::_doFlushMessageQueue_url_(IVar9,IVar10,local_170);
  if ((self != 0) && (self - IVar9 != 0)) {
    objc_stub::_doFlushMessageQueue_url_(self,self - IVar9,IVar10,local_170);
  }
  IVar8 = objc_stub::length(IVar8);
  puVar6 = PTR__OBJC_CLASS___NSString_001416d0;
  if (IVar8 == 0) {
    IVar8 = getNumberRandom_((ID)PTR_AntForestManager_001416e8,0xf);
    IVar10 = NSString::stringWithFormat_
                       ((ID)puVar6,
                        &
                        cf____handlerName___rpc___data____operationType___alipay_antforest_forest_h5_queryCommonSign___showError__false__showLoading__false__requestData_____bizType________withEntity__true____appName___antforest___getResponse__true___callbackId___rpc_______qcs___
                       );
    (*(code *)PTR__objc_release_00124188)(IVar8);
    objc_stub::_doFlushMessageQueue_url_(IVar9,IVar10,local_170);
    if ((self != 0) && (self - IVar9 != 0)) {
      objc_stub::_doFlushMessageQueue_url_(self,self - IVar9,IVar10,local_170);
    }
  }
  IVar8 = NSString::stringWithFormat_
                    ((ID)PTR__OBJC_CLASS___NSString_001416d0,
                     &
                     cf_____>_try_if_window_AlipayJSBridge__window_AlipayJSBridge_call__varuid______vareid______varsc______varreq___source__ANTFOREST__sceneCode_sc_requestType__rpc__userId_uid___if_eid_length_req_0__entityId_eid_window_AlipayJSBridge_call__rpc___operationType__com_alipay_antiep_sign__requestData_req_headers___source___chInfo_ch_appcenter__chsub_9patch___ags_source___chInfo_ch_appcenter__chsub_9patch___getResponse_true__function_res__console_log___AntForestPort_AlipayJSBridgesignreturned___res_____window_AlipayJSBridge_call__rpc___operationType__com_alipay_antiep_sign__requestData___source__ANTFOREST__sceneCode__ANTFOREST_LIANXU_SIGN_2025__requestType__rpc__userId_uid___headers___source___chInfo_ch_appcenter__chsub_9patch___ags_source___chInfo_ch_appcenter__chsub_9patch___getResponse_true__function_res__console_log___AntForestPort_AlipayJSBridgelianxusignreturned___res_______catch_e________
                    );
  executeRewardTaskScriptOnWebView_(param_1,IVar8);
LAB_00067074:
  if (*(long *)PTR____stack_chk_guard_00124230 - local_28 != 0) {
                    /* WARNING: Subroutine does not return */
    ___stack_chk_fail(*(long *)PTR____stack_chk_guard_00124230 - local_28);
  }
  return;
}

