
/* WARNING: Function: _objc_storeStrong replaced with injection: _objc_store_fixup */
/* WARNING: Function: _objc_retainAutoreleasedReturnValue replaced with injection:
   _objc_retain_fixup */
/* WARNING: Function: _objc_autoreleaseReturnValue replaced with injection: _objc_retain_fixup */

ID _AFXExtTargetsFromBridge(ID param_1)

{
  undefined *puVar1;
  uint uVar2;
  ID self;
  ID IVar3;
  ID local_18;
  
  self = NSMutableSet::set((ID)PTR__OBJC_CLASS___NSMutableSet_001418d8);
  puVar1 = PTR_s_evaluateJavaScript_completionHan_00141670;
  if (param_1 == 0) {
    local_18 = NSMutableSet::allObjects(self);
  }
  else {
    uVar2 = _objc_opt_respondsToSelector(param_1,PTR_s_contentView_0013f7e8);
    if ((uVar2 & 1) != 0) {
      IVar3 = _objc_msgSend(param_1,PTR_s_contentView_0013f7e8);
      if ((IVar3 != 0) && (uVar2 = _objc_opt_respondsToSelector(IVar3,puVar1), (uVar2 & 1) != 0)) {
        NSMutableSet::addObject_(self,IVar3);
      }
      if ((((IVar3 != 0) &&
           (uVar2 = _objc_opt_respondsToSelector(IVar3,PTR_s_webView_00141650), (uVar2 & 1) != 0))
          && (IVar3 = _objc_msgSend(IVar3,PTR_s_webView_00141650), IVar3 != 0)) &&
         (uVar2 = _objc_opt_respondsToSelector(IVar3,puVar1), (uVar2 & 1) != 0)) {
        NSMutableSet::addObject_(self,IVar3);
      }
    }
    uVar2 = _objc_opt_respondsToSelector(param_1,PTR_s_webView_00141650);
    if ((((uVar2 & 1) != 0) && (IVar3 = _objc_msgSend(param_1,PTR_s_webView_00141650), IVar3 != 0))
       && (uVar2 = _objc_opt_respondsToSelector(IVar3,puVar1), (uVar2 & 1) != 0)) {
      NSMutableSet::addObject_(self,IVar3);
    }
    local_18 = NSMutableSet::allObjects(self);
  }
  return local_18;
}

