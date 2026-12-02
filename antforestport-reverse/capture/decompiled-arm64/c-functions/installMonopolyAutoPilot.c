
/* WARNING: Function: _objc_storeStrong replaced with injection: _objc_store_fixup */
/* WARNING: Function: _objc_retainAutoreleasedReturnValue replaced with injection:
   _objc_retain_fixup */

void _installMonopolyAutoPilot(undefined8 param_1)

{
  undefined *puVar1;
  undefined8 uVar2;
  ulong uVar3;
  undefined8 uVar4;
  
  uVar2 = _findWebViewInController(param_1);
  puVar1 = PTR_s_evaluateJavaScript_completionHan_00141670;
  uVar3 = _objc_opt_respondsToSelector(uVar2,PTR_s_evaluateJavaScript_completionHan_00141670);
  if ((uVar3 & 1) != 0) {
    uVar4 = (*(code *)PTR__objc_retain_00124190)(&cf__);
    (*(code *)PTR__objc_msgSend_00124158)(uVar2,puVar1,uVar4,&___block_literal_global_2063);
  }
  return;
}

