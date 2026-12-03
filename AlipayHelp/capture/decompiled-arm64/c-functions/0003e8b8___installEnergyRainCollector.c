
/* WARNING: Function: _objc_storeStrong replaced with injection: _objc_store_fixup */
/* WARNING: Function: _objc_retainAutoreleasedReturnValue replaced with injection:
   _objc_retain_fixup */

void _installEnergyRainCollector(ID param_1)

{
  bool bVar1;
  undefined *puVar2;
  undefined *puVar3;
  long lVar4;
  ulong uVar5;
  long lVar6;
  undefined8 uVar7;
  ID local_88;
  undefined *local_78;
  undefined4 local_70;
  undefined4 local_6c;
  code *local_68;
  undefined *local_60;
  undefined8 local_58;
  undefined *local_50;
  undefined8 local_48;
  undefined *local_40;
  bool local_31;
  ID local_30;
  long local_28;
  ID local_18;
  
  local_18 = param_1;
  lVar4 = _objc_getAssociatedObject(param_1,_installEnergyRainCollector_collectorKey);
  (*(code *)PTR__objc_release_00124188)();
  if (lVar4 == 0) {
    uVar5 = _objc_opt_respondsToSelector(local_18,PTR_s_webView_00141650);
    local_31 = false;
    bVar1 = (uVar5 & 1) == 0;
    if (bVar1) {
      local_88 = 0;
    }
    else {
      local_88 = _objc_msgSend(local_18,PTR_s_webView_00141650);
      local_30 = local_88;
    }
    local_31 = !bVar1;
    local_28 = (*(code *)PTR__objc_retain_00124190)(local_88);
    if ((local_31 & 1U) != 0) {
      (*(code *)PTR__objc_release_00124188)(local_30);
    }
    if (local_28 == 0) {
      lVar6 = _findWebViewInController(local_18);
      lVar4 = local_28;
      local_28 = lVar6;
      (*(code *)PTR__objc_release_00124188)(lVar4);
    }
    local_40 = PTR_s_evaluateJavaScript_completionHan_00141670;
    uVar5 = _objc_opt_respondsToSelector(local_28,PTR_s_evaluateJavaScript_completionHan_00141670);
    if ((uVar5 & 1) == 0) {
      _NSLog(&cf__AntForestRain_collectorunavailable);
    }
    else {
      _objc_setAssociatedObject
                (local_18,_installEnergyRainCollector_collectorKey,PTR____kCFBooleanTrue_00124340,1)
      ;
      uVar7 = (*(code *)PTR__objc_retain_00124190)(&cfstringStruct_001295b8);
      lVar4 = local_28;
      puVar3 = local_40;
      puVar2 = PTR__objc_msgSend_00124158;
      local_50 = PTR__objc_msgSend_00124158;
      local_78 = PTR___NSConcreteStackBlock_00124210;
      local_70 = 0xc2000000;
      local_6c = 0;
      local_68 = ___installEnergyRainCollector_block_invoke;
      local_60 = &___block_descriptor_40_e8_32s_e20_v24__0_8__NSError_16l;
      local_48 = uVar7;
      local_58 = (*(code *)PTR__objc_retain_00124190)(local_18);
      (*(code *)puVar2)(lVar4,puVar3,uVar7,&local_78);
    }
  }
  return;
}

