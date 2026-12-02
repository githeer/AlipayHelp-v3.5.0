void AntForestManager::handleOrchardManureSpreadResponse_(ID param_1,SEL param_2,ID param_3)
{
  setManorManureSpreadSentAt_(param_1,0.0);
  puVar1 = PTR__OBJC_CLASS___NSString_001416d0;
  IVar3 = objc_stub::objectForKeyedSubscript_(param_3,&cf_resultCode);
  IVar4 = NSString::stringWithFormat_((ID)puVar1,&cf___);
  puVar1 = PTR__OBJC_CLASS___NSString_001416d0;
  IVar3 = objc_stub::objectForKeyedSubscript_(param_3,&cf_resultDesc);
  IVar5 = NSString::stringWithFormat_((ID)puVar1,&cf___);
  IVar3 = NSUserDefaults::standardUserDefaults((ID)PTR__OBJC_CLASS___NSUserDefaults_001416c8);
  uVar6 = _getCurrentDateString();
  IVar7 = NSString::isEqualToString_(IVar4,&cf_100);
  puVar1 = PTR__OBJC_CLASS___NSString_001416d0;
  if ((IVar7 & 1) == 0) {
    NSString::length(IVar4);
    NSString::length(IVar5);
    IVar3 = NSString::stringWithFormat_((ID)puVar1,&cf_Q_WegRzb_);
    recordStage_(param_1,IVar3);
  }
  else {
    IVar4 = afpOrchardTaobaoData_(param_1,param_3);
    IVar5 = objc_stub::objectForKeyedSubscript_(IVar4,&cf_currentStage);
    uVar8 = _objc_opt_class(PTR__OBJC_CLASS___NSDictionary_00141748);
    uVar2 = _objc_opt_isKindOfClass(IVar5,uVar8);
    local_89 = (uVar2 & 1) == 0;
    if (local_89) {
    }
    else {
      local_1d0 = objc_stub::objectForKeyedSubscript_(IVar4,&cf_currentStage);
      local_88 = local_1d0;
    }
    local_89 = !local_89;
    if (local_89) {
    }
    IVar5 = objc_stub::objectForKeyedSubscript_(IVar4,&cf_stageText);
    uVar8 = _objc_opt_class(PTR__OBJC_CLASS___NSString_001416d0);
    uVar2 = _objc_opt_isKindOfClass(IVar5,uVar8);
    local_a1 = (uVar2 & 1) == 0;
    if (local_a1) {
      local_200 = &cf___;
    }
    else {
      local_200 = (cfstringStruct *)objc_stub::objectForKeyedSubscript_(IVar4,&cf_stageText);
      local_a0 = local_200;
    }
    local_a1 = !local_a1;
    if (local_a1) {
    }
    IVar5 = objc_stub::objectForKeyedSubscript_(IVar4,&cf_totalValue);
    uVar2 = _objc_opt_respondsToSelector(IVar5,PTR_s_integerValue_0013fd28);
    local_b9 = (uVar2 & 1) == 0;
    if (local_b9) {
      local_230 = 0xffffffffffffffff;
    }
    else {
      local_b8 = objc_stub::objectForKeyedSubscript_(IVar4,&cf_totalValue);
      local_230 = objc_stub::integerValue(local_b8);
    }
    local_b9 = !local_b9;
    if (local_b9) {
    }
    if (((long)local_230 < 0) || (lVar9 = manorManureOldTotal(param_1), (long)lVar9 < 1)) {
      local_258 = -1;
    }
    else {
      lVar9 = manorManureOldTotal(param_1);
      local_258 = local_230 - lVar9;
    }
    puVar1 = PTR__OBJC_CLASS___NSString_001416d0;
    objc_stub::length(IVar7);
    manorManureOldTotal(param_1);
    if (-1 < local_258) {
      local_d0 = NSString::stringWithFormat_((ID)PTR__OBJC_CLASS___NSString_001416d0,&cf__ld);
    }
    IVar4 = NSString::stringWithFormat_((ID)puVar1,&cf_Q_WebR);
    recordStage_(param_1,IVar4);
    if (-1 < local_258) {
      if (local_258 + -1 == 0 || local_258 < 1) {
        NSUserDefaults::setObject_forKey_(IVar3,local_258 + -1,uVar6,&cf_orchardManureDoneDate);
        recordStage_(param_1,0x12ced8);
      }
    }
  }
  return;
}