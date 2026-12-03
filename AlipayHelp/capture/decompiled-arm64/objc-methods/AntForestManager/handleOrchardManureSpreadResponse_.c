
/* WARNING: Function: _objc_storeStrong replaced with injection: _objc_store_fixup */
/* WARNING: Function: _objc_retainAutoreleasedReturnValue replaced with injection:
   _objc_retain_fixup */
/* Function Stack Size: 0x18 bytes */

void AntForestManager::handleOrchardManureSpreadResponse_(ID param_1,SEL param_2,ID param_3)

{
  undefined *puVar1;
  uint uVar2;
  ID IVar3;
  ID IVar4;
  ID IVar5;
  undefined8 uVar6;
  ID IVar7;
  undefined8 uVar8;
  long_long lVar9;
  long local_258;
  ID local_230;
  cfstringStruct *local_200;
  ID local_1d0;
  ID local_d0;
  bool local_b9;
  ID local_b8;
  bool local_a1;
  cfstringStruct *local_a0;
  bool local_89;
  ID local_88;
  
  setManorManureSpreadSentAt_(param_1,0.0);
  puVar1 = PTR__OBJC_CLASS___NSString_001416d0;
  IVar3 = objc_stub::objectForKeyedSubscript_(param_3,&cf_resultCode);
  IVar4 = NSString::stringWithFormat_((ID)puVar1,&cf___);
  (*(code *)PTR__objc_release_00124188)(IVar3);
  puVar1 = PTR__OBJC_CLASS___NSString_001416d0;
  IVar3 = objc_stub::objectForKeyedSubscript_(param_3,&cf_resultDesc);
  IVar5 = NSString::stringWithFormat_((ID)puVar1,&cf___);
  (*(code *)PTR__objc_release_00124188)(IVar3);
  IVar3 = NSUserDefaults::standardUserDefaults((ID)PTR__OBJC_CLASS___NSUserDefaults_001416c8);
  uVar6 = _getCurrentDateString();
  IVar7 = NSString::isEqualToString_(IVar4,&cf_100);
  puVar1 = PTR__OBJC_CLASS___NSString_001416d0;
  if ((IVar7 & 1) == 0) {
    NSString::length(IVar4);
    NSString::length(IVar5);
    IVar3 = NSString::stringWithFormat_((ID)puVar1,&cf_Q_WegRzb_);
    recordStage_(param_1,IVar3);
    (*(code *)PTR__objc_release_00124188)(IVar3);
  }
  else {
    IVar4 = afpOrchardTaobaoData_(param_1,param_3);
    IVar5 = objc_stub::objectForKeyedSubscript_(IVar4,&cf_currentStage);
    uVar8 = _objc_opt_class(PTR__OBJC_CLASS___NSDictionary_00141748);
    uVar2 = _objc_opt_isKindOfClass(IVar5,uVar8);
    local_89 = (uVar2 & 1) == 0;
    if (local_89) {
      local_1d0 = 0;
    }
    else {
      local_1d0 = objc_stub::objectForKeyedSubscript_(IVar4,&cf_currentStage);
      local_88 = local_1d0;
    }
    local_89 = !local_89;
    IVar4 = (*(code *)PTR__objc_retain_00124190)(local_1d0);
    if (local_89) {
      (*(code *)PTR__objc_release_00124188)(local_88);
    }
    (*(code *)PTR__objc_release_00124188)(IVar5);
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
    IVar7 = (*(code *)PTR__objc_retain_00124190)(local_200);
    if (local_a1) {
      (*(code *)PTR__objc_release_00124188)(local_a0);
    }
    (*(code *)PTR__objc_release_00124188)(IVar5);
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
      (*(code *)PTR__objc_release_00124188)(local_b8);
    }
    (*(code *)PTR__objc_release_00124188)(IVar5);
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
    (*(code *)PTR__objc_release_00124188)(IVar4);
    if (-1 < local_258) {
      (*(code *)PTR__objc_release_00124188)(local_d0);
      if (local_258 + -1 == 0 || local_258 < 1) {
        NSUserDefaults::setObject_forKey_(IVar3,local_258 + -1,uVar6,&cf_orchardManureDoneDate);
        recordStage_(param_1,0x12ced8);
      }
    }
  }
  return;
}

