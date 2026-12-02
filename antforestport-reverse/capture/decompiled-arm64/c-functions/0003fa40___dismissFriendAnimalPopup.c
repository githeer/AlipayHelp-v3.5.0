
/* WARNING: Function: _objc_storeStrong replaced with injection: _objc_store_fixup */
/* WARNING: Function: _objc_retainAutoreleasedReturnValue replaced with injection:
   _objc_retain_fixup */

void _dismissFriendAnimalPopup(long param_1)

{
  undefined *puVar1;
  long lVar2;
  ulong uVar3;
  undefined8 uVar4;
  
  if (((param_1 != 0) &&
      (lVar2 = _findWebViewInController(param_1),
      puVar1 = PTR_s_evaluateJavaScript_completionHan_00141670, lVar2 != 0)) &&
     (uVar3 = _objc_opt_respondsToSelector(lVar2,PTR_s_evaluateJavaScript_completionHan_00141670),
     (uVar3 & 1) != 0)) {
    uVar4 = (*(code *)PTR__objc_retain_00124190)(&cf__);
    (*(code *)PTR__objc_msgSend_00124158)(lVar2,puVar1,uVar4,&___block_literal_global_2036);
  }
  return;
}

