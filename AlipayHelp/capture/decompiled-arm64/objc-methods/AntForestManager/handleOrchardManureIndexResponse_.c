
/* WARNING: Function: _objc_storeStrong replaced with injection: _objc_store_fixup */
/* WARNING: Function: _objc_retainAutoreleasedReturnValue replaced with injection:
   _objc_retain_fixup */
/* Function Stack Size: 0x18 bytes */

void AntForestManager::handleOrchardManureIndexResponse_(ID param_1,SEL param_2,ID param_3)

{
  bool bVar1;
  undefined *puVar2;
  undefined *self;
  uint uVar3;
  ID IVar4;
  ID IVar5;
  ID IVar6;
  undefined8 uVar7;
  ID IVar8;
  cfstringStruct *pcVar9;
  ID IVar10;
  ID IVar11;
  ID IVar12;
  double extraout_d0;
  cfstringStruct *local_528;
  ID local_498;
  cfstringStruct *local_438;
  long_long local_3d0;
  ID local_398;
  ID local_360;
  ID local_300;
  ID local_2d0;
  ID local_2a0;
  ID local_270;
  ID local_170;
  cfstringStruct *local_150;
  cfstringStruct *local_140;
  bool local_111;
  ID local_110;
  bool local_f9;
  ID local_f8;
  bool local_e1;
  ID local_e0;
  bool local_b9;
  ID local_b8;
  bool local_a1;
  ID local_a0;
  bool local_89;
  ID local_88;
  bool local_71;
  ID local_70;
  
  setManorManureIndexSentAt_(param_1,0.0);
  puVar2 = PTR__OBJC_CLASS___NSString_001416d0;
  IVar4 = objc_stub::objectForKeyedSubscript_(param_3,&cf_resultCode);
  IVar5 = NSString::stringWithFormat_((ID)puVar2,&cf___);
  (*(code *)PTR__objc_release_00124188)(IVar4);
  IVar4 = NSString::isEqualToString_(IVar5,&cf_100);
  puVar2 = PTR__OBJC_CLASS___NSString_001416d0;
  if ((IVar4 & 1) == 0) {
    NSString::length(IVar5);
    self = PTR__OBJC_CLASS___NSString_001416d0;
    IVar4 = objc_stub::objectForKeyedSubscript_(param_3,&cf_resultDesc);
    IVar5 = NSString::stringWithFormat_((ID)self,&cf___);
    IVar6 = NSString::stringWithFormat_((ID)puVar2,&cfstringStruct_0012cab8);
    recordStage_(param_1,IVar6);
    (*(code *)PTR__objc_release_00124188)(IVar6);
    (*(code *)PTR__objc_release_00124188)(IVar5);
    (*(code *)PTR__objc_release_00124188)(IVar4);
    return;
  }
  IVar4 = afpOrchardTaobaoData_(param_1,param_3);
  if (IVar4 == 0) {
    recordStage_(param_1,0x12caf8);
    return;
  }
  IVar5 = objc_stub::objectForKeyedSubscript_(IVar4,&cf_gameInfo);
  uVar7 = _objc_opt_class(PTR__OBJC_CLASS___NSDictionary_00141748);
  uVar3 = _objc_opt_isKindOfClass(IVar5,uVar7);
  local_71 = (uVar3 & 1) == 0;
  if (local_71) {
    local_270 = 0;
  }
  else {
    local_270 = objc_stub::objectForKeyedSubscript_(IVar4,&cf_gameInfo);
    local_70 = local_270;
  }
  local_71 = !local_71;
  IVar4 = (*(code *)PTR__objc_retain_00124190)(local_270);
  if (local_71) {
    (*(code *)PTR__objc_release_00124188)(local_70);
  }
  (*(code *)PTR__objc_release_00124188)(IVar5);
  IVar5 = objc_stub::objectForKeyedSubscript_(IVar4,&cf_accountInfo);
  uVar7 = _objc_opt_class(PTR__OBJC_CLASS___NSDictionary_00141748);
  uVar3 = _objc_opt_isKindOfClass(IVar5,uVar7);
  local_89 = (uVar3 & 1) == 0;
  if (local_89) {
    local_2a0 = 0;
  }
  else {
    local_2a0 = objc_stub::objectForKeyedSubscript_(IVar4,&cf_accountInfo);
    local_88 = local_2a0;
  }
  local_89 = !local_89;
  IVar6 = (*(code *)PTR__objc_retain_00124190)(local_2a0);
  if (local_89) {
    (*(code *)PTR__objc_release_00124188)(local_88);
  }
  (*(code *)PTR__objc_release_00124188)(IVar5);
  IVar5 = objc_stub::objectForKeyedSubscript_(IVar4,&cf_plantInfo);
  uVar7 = _objc_opt_class(PTR__OBJC_CLASS___NSDictionary_00141748);
  uVar3 = _objc_opt_isKindOfClass(IVar5,uVar7);
  local_a1 = (uVar3 & 1) == 0;
  if (local_a1) {
    local_2d0 = 0;
  }
  else {
    local_2d0 = objc_stub::objectForKeyedSubscript_(IVar4,&cf_plantInfo);
    local_a0 = local_2d0;
  }
  local_a1 = !local_a1;
  IVar4 = (*(code *)PTR__objc_retain_00124190)(local_2d0);
  if (local_a1) {
    (*(code *)PTR__objc_release_00124188)(local_a0);
  }
  (*(code *)PTR__objc_release_00124188)(IVar5);
  IVar5 = objc_stub::objectForKeyedSubscript_(IVar4,&cf_seedStage);
  uVar7 = _objc_opt_class(PTR__OBJC_CLASS___NSDictionary_00141748);
  uVar3 = _objc_opt_isKindOfClass(IVar5,uVar7);
  local_b9 = (uVar3 & 1) == 0;
  if (local_b9) {
    local_300 = 0;
  }
  else {
    local_300 = objc_stub::objectForKeyedSubscript_(IVar4,&cf_seedStage);
    local_b8 = local_300;
  }
  local_b9 = !local_b9;
  IVar4 = (*(code *)PTR__objc_retain_00124190)(local_300);
  if (local_b9) {
    (*(code *)PTR__objc_release_00124188)(local_b8);
  }
  (*(code *)PTR__objc_release_00124188)(IVar5);
  puVar2 = PTR__OBJC_CLASS___NSString_001416d0;
  IVar5 = objc_stub::objectForKeyedSubscript_(IVar6,&cf_happyPoint);
  IVar8 = NSString::stringWithFormat_((ID)puVar2,&cf___);
  (*(code *)PTR__objc_release_00124188)(IVar5);
  IVar5 = NSString::integerValue(IVar8);
  IVar8 = objc_stub::objectForKeyedSubscript_(IVar6,&cf_wateringCost);
  uVar3 = _objc_opt_respondsToSelector(IVar8,PTR_s_integerValue_0013fd28);
  local_e1 = (uVar3 & 1) == 0;
  if (local_e1) {
    local_360 = 0;
  }
  else {
    local_e0 = objc_stub::objectForKeyedSubscript_(IVar6,&cf_wateringCost);
    local_360 = objc_stub::integerValue(local_e0);
  }
  local_e1 = !local_e1;
  if (local_e1) {
    (*(code *)PTR__objc_release_00124188)(local_e0);
  }
  (*(code *)PTR__objc_release_00124188)(IVar8);
  IVar8 = objc_stub::objectForKeyedSubscript_(IVar6,&cf_wateringLeftTimes);
  uVar3 = _objc_opt_respondsToSelector(IVar8,PTR_s_integerValue_0013fd28);
  local_f9 = (uVar3 & 1) == 0;
  if (local_f9) {
    local_398 = 0;
  }
  else {
    local_f8 = objc_stub::objectForKeyedSubscript_(IVar6,&cf_wateringLeftTimes);
    local_398 = objc_stub::integerValue(local_f8);
  }
  local_f9 = !local_f9;
  if (local_f9) {
    (*(code *)PTR__objc_release_00124188)(local_f8);
  }
  (*(code *)PTR__objc_release_00124188)(IVar8);
  IVar6 = objc_stub::objectForKeyedSubscript_(IVar4,&cf_totalValue);
  uVar3 = _objc_opt_respondsToSelector(IVar6,PTR_s_integerValue_0013fd28);
  local_111 = (uVar3 & 1) == 0;
  if (local_111) {
    local_3d0 = 0;
  }
  else {
    local_110 = objc_stub::objectForKeyedSubscript_(IVar4,&cf_totalValue);
    local_3d0 = objc_stub::integerValue(local_110);
  }
  local_111 = !local_111;
  if (local_111) {
    (*(code *)PTR__objc_release_00124188)(local_110);
  }
  (*(code *)PTR__objc_release_00124188)(IVar6);
  setManorManureOldTotal_(param_1,local_3d0);
  IVar4 = NSString::stringWithFormat_
                    ((ID)PTR__OBJC_CLASS___NSString_001416d0,&cfstringStruct_0012cc18);
  recordStage_(param_1,IVar4);
  (*(code *)PTR__objc_release_00124188)(IVar4);
  if ((long)local_398 < 1) {
    recordStage_(param_1,0x12cc38);
    return;
  }
  IVar4 = local_360;
  if ((0 < (long)local_360) &&
     (IVar4 = IVar5 - local_360, IVar4 == 0 || (long)IVar5 < (long)local_360)) {
    IVar4 = NSString::stringWithFormat_((ID)PTR__OBJC_CLASS___NSString_001416d0,&cf_Q_W_PN<P);
    recordStage_(param_1,IVar4);
    (*(code *)PTR__objc_release_00124188)(IVar4);
    return;
  }
  _getCurrentDateString(IVar4);
  IVar4 = NSUserDefaults::standardUserDefaults((ID)PTR__OBJC_CLASS___NSUserDefaults_001416c8);
  IVar5 = NSString::stringWithFormat_
                    ((ID)PTR__OBJC_CLASS___NSString_001416d0,&cf_orchardManureTried___);
  pcVar9 = (cfstringStruct *)NSUserDefaults::stringForKey_(IVar4,IVar5);
  if (pcVar9 == (cfstringStruct *)0x0) {
    local_438 = &cf___;
  }
  else {
    local_438 = pcVar9;
  }
  IVar6 = (*(code *)PTR__objc_retain_00124190)(local_438);
  (*(code *)PTR__objc_release_00124188)(pcVar9);
  local_140 = (cfstringStruct *)0x0;
  local_150 = (cfstringStruct *)0x0;
  IVar8 = objc_stub::containsString_(IVar6,&cf_null_);
  if ((IVar8 & 1) == 0) {
    local_140 = &cf_null;
    local_150 = &cf_null_;
    goto LAB_000638c0;
  }
  pcVar9 = (cfstringStruct *)afpProbeWuaFromNativeClasses(param_1);
  IVar8 = objc_stub::length((ID)pcVar9);
  if ((IVar8 == 0) ||
     (IVar8 = objc_stub::containsString_(IVar6,&cf_native_),
     puVar2 = PTR__OBJC_CLASS___NSString_001416d0, (IVar8 & 1) != 0)) {
    IVar8 = objc_stub::containsString_(IVar6,&cf_nowua_);
    if ((IVar8 & 1) == 0) {
      local_140 = (cfstringStruct *)0x0;
      local_150 = &cf_nowua_;
      goto LAB_0006389c;
    }
    recordStage_(param_1,0x12cd78);
    bVar1 = true;
  }
  else {
    objc_stub::length((ID)pcVar9);
    NSString::stringWithFormat_((ID)puVar2,&cf_N);
    (*(code *)PTR__objc_release_00124188)(0);
    local_150 = &cf_native_;
    local_140 = pcVar9;
LAB_0006389c:
    bVar1 = false;
  }
  if (bVar1) {
    return;
  }
LAB_000638c0:
  IVar8 = farmBridge(param_1);
  if (IVar8 != 0) {
    IVar10 = effectiveUrlForSceneCode_(param_1,0x128198);
    if (IVar10 == 0) {
      local_498 = effectiveUrlForBridge_(param_1,IVar8);
      local_170 = local_498;
    }
    else {
      local_498 = IVar10;
    }
    IVar11 = (*(code *)PTR__objc_retain_00124190)(local_498);
    if (IVar10 == 0) {
      (*(code *)PTR__objc_release_00124188)(local_170);
    }
    (*(code *)PTR__objc_release_00124188)(IVar10);
    puVar2 = PTR__OBJC_CLASS___NSString_001416d0;
    IVar10 = NSDate::date((ID)PTR__OBJC_CLASS___NSDate_00141768);
    NSDate::timeIntervalSince1970(IVar10);
    NSString::stringWithFormat_((ID)puVar2,&cf__ld);
    (*(code *)PTR__objc_release_00124188)(IVar10);
    IVar10 = objc_stub::length((ID)local_140);
    if (IVar10 != 0) {
      NSString::stringWithFormat_
                ((ID)PTR__OBJC_CLASS___NSString_001416d0,
                 &
                 cf____requestType___NORMAL___sceneCode___ORCHARD___source___ch_appcenter__chsub_9patch___useWua__true__version___0_1_2411251623_29___wua________
                );
      (*(code *)PTR__objc_release_00124188)(0);
    }
    puVar2 = PTR__OBJC_CLASS___NSString_001416d0;
    IVar10 = getNumberRandom_((ID)PTR_AntForestManager_001416e8,0xf);
    IVar12 = NSString::stringWithFormat_
                       ((ID)puVar2,
                        &
                        cf____handlerName___rpc___data____operationType___com_alipay_antfarm_orchardSpreadManure___showError__false__showLoading__false__headers____source___ch_appcenter__chsub_9patch___ags_source___ch_appcenter__chsub_9patch____requestData______getResponse__true___callbackId___rpc_______omanure___
                       );
    (*(code *)PTR__objc_release_00124188)(IVar10);
    if (local_150 == (cfstringStruct *)0x0) {
      local_528 = &cf___;
    }
    else {
      local_528 = local_150;
    }
    IVar6 = objc_stub::stringByAppendingString_(IVar6,local_528);
    NSUserDefaults::setObject_forKey_(IVar4,IVar6,IVar5);
    (*(code *)PTR__objc_release_00124188)(IVar6);
    safeFlushBridge_message_url_(param_1,IVar8,IVar12,IVar11);
    IVar4 = NSDate::date((ID)PTR__OBJC_CLASS___NSDate_00141768);
    NSDate::timeIntervalSince1970(IVar4);
    setManorManureSpreadSentAt_(param_1,extraout_d0);
    (*(code *)PTR__objc_release_00124188)(IVar4);
    IVar4 = NSString::stringWithFormat_((ID)PTR__OBJC_CLASS___NSString_001416d0,&cf_Q_W_Se_);
    recordStage_(param_1,IVar4);
    (*(code *)PTR__objc_release_00124188)(IVar4);
  }
  return;
}

