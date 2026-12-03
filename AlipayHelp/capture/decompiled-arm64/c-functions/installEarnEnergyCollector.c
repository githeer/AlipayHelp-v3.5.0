
/* WARNING: Function: _objc_storeStrong replaced with injection: _objc_store_fixup */
/* WARNING: Function: _objc_retainAutoreleasedReturnValue replaced with injection:
   _objc_retain_fixup */

void _installEarnEnergyCollector(ID param_1)

{
  undefined *puVar1;
  undefined *puVar2;
  undefined8 uVar3;
  long lVar4;
  ulong uVar5;
  undefined8 uVar6;
  ID local_98;
  undefined *local_88;
  undefined4 local_80;
  undefined4 local_7c;
  code *local_78;
  undefined *local_70;
  undefined8 local_68;
  undefined *local_60;
  undefined8 local_58;
  undefined *local_50;
  byte local_41;
  ID local_40;
  byte local_31;
  ID local_30;
  undefined8 local_28;
  ID local_18;
  
  local_18 = param_1;
  lVar4 = _objc_getAssociatedObject(param_1,_installEarnEnergyCollector_collectorKey);
  (*(code *)PTR__objc_release_00124188)();
  if (lVar4 == 0) {
    _objc_setAssociatedObject
              (local_18,_installEarnEnergyCollector_collectorKey,PTR____kCFBooleanTrue_00124340,1);
    uVar5 = _objc_opt_respondsToSelector(local_18,PTR_s_webView_00141650);
    local_31 = 0;
    local_41 = 0;
    if ((uVar5 & 1) == 0) {
      local_98 = _findWebViewInController(local_18);
      local_41 = 1;
      local_40 = local_98;
    }
    else {
      local_98 = _objc_msgSend(local_18,PTR_s_webView_00141650);
      local_31 = 1;
      local_30 = local_98;
    }
    local_28 = (*(code *)PTR__objc_retain_00124190)(local_98);
    if ((local_41 & 1) != 0) {
      (*(code *)PTR__objc_release_00124188)(local_40);
    }
    if ((local_31 & 1) != 0) {
      (*(code *)PTR__objc_release_00124188)(local_30);
    }
    local_50 = PTR_s_evaluateJavaScript_completionHan_00141670;
    uVar5 = _objc_opt_respondsToSelector(local_28,PTR_s_evaluateJavaScript_completionHan_00141670);
    if ((uVar5 & 1) != 0) {
      uVar6 = (*(code *)PTR__objc_retain_00124190)(&cfstringStruct_00129978);
      uVar3 = local_28;
      puVar2 = local_50;
      puVar1 = PTR__objc_msgSend_00124158;
      local_60 = PTR__objc_msgSend_00124158;
      local_88 = PTR___NSConcreteStackBlock_00124210;
      local_80 = 0xc2000000;
      local_7c = 0;
      local_78 = ___installEarnEnergyCollector_block_invoke;
      local_70 = &___block_descriptor_40_e8_32s_e20_v24__0_8__NSError_16l;
      local_58 = uVar6;
      local_68 = (*(code *)PTR__objc_retain_00124190)(local_18);
      (*(code *)puVar1)(uVar3,puVar2,uVar6,&local_88);
    }
  }
  return;
}

