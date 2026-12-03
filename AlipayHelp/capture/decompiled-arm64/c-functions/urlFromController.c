
/* WARNING: Function: _objc_storeStrong replaced with injection: _objc_store_fixup */
/* WARNING: Function: _objc_autoreleaseReturnValue replaced with injection: _objc_retain_fixup */
/* WARNING: Function: _objc_retainAutoreleasedReturnValue replaced with injection:
   _objc_retain_fixup */

ID _urlFromController(ID param_1)

{
  bool bVar1;
  ulong uVar2;
  ID IVar3;
  undefined8 uVar4;
  ID local_18;
  
  if (param_1 != 0) {
    uVar2 = _objc_opt_respondsToSelector(param_1,PTR_s_curUrl_00141660);
    if ((uVar2 & 1) != 0) {
      IVar3 = _objc_msgSend(param_1,PTR_s_curUrl_00141660);
      uVar4 = _objc_opt_class(PTR__OBJC_CLASS___NSURL_00141888);
      uVar2 = _objc_opt_isKindOfClass(IVar3,uVar4);
      if ((uVar2 & 1) == 0) {
        uVar4 = _objc_opt_class(PTR__OBJC_CLASS___NSString_001416d0);
        uVar2 = _objc_opt_isKindOfClass(IVar3,uVar4);
        if ((uVar2 & 1) == 0) {
          bVar1 = false;
        }
        else {
          local_18 = NSURL::URLWithString_((ID)PTR__OBJC_CLASS___NSURL_00141888,IVar3);
          bVar1 = true;
        }
      }
      else {
        local_18 = (*(code *)PTR__objc_retain_00124190)(IVar3);
        bVar1 = true;
      }
      if (bVar1) {
        return local_18;
      }
    }
    uVar2 = _objc_opt_respondsToSelector(param_1,PTR_s_url_00140e80);
    if ((uVar2 & 1) != 0) {
      IVar3 = _objc_msgSend(param_1,PTR_s_url_00140e80);
      uVar4 = _objc_opt_class(PTR__OBJC_CLASS___NSURL_00141888);
      uVar2 = _objc_opt_isKindOfClass(IVar3,uVar4);
      if ((uVar2 & 1) == 0) {
        uVar4 = _objc_opt_class(PTR__OBJC_CLASS___NSString_001416d0);
        uVar2 = _objc_opt_isKindOfClass(IVar3,uVar4);
        if ((uVar2 & 1) == 0) {
          bVar1 = false;
        }
        else {
          local_18 = NSURL::URLWithString_((ID)PTR__OBJC_CLASS___NSURL_00141888,IVar3);
          bVar1 = true;
        }
      }
      else {
        local_18 = (*(code *)PTR__objc_retain_00124190)(IVar3);
        bVar1 = true;
      }
      if (bVar1) {
        return local_18;
      }
    }
    uVar2 = _objc_opt_respondsToSelector(param_1,PTR_s_currentUrl_00141668);
    if ((uVar2 & 1) != 0) {
      IVar3 = _objc_msgSend(param_1,PTR_s_currentUrl_00141668);
      uVar4 = _objc_opt_class(PTR__OBJC_CLASS___NSURL_00141888);
      uVar2 = _objc_opt_isKindOfClass(IVar3,uVar4);
      if ((uVar2 & 1) == 0) {
        uVar4 = _objc_opt_class(PTR__OBJC_CLASS___NSString_001416d0);
        uVar2 = _objc_opt_isKindOfClass(IVar3,uVar4);
        if ((uVar2 & 1) == 0) {
          bVar1 = false;
        }
        else {
          local_18 = NSURL::URLWithString_((ID)PTR__OBJC_CLASS___NSURL_00141888,IVar3);
          bVar1 = true;
        }
      }
      else {
        local_18 = (*(code *)PTR__objc_retain_00124190)(IVar3);
        bVar1 = true;
      }
      if (bVar1) {
        return local_18;
      }
    }
    IVar3 = _findWebViewInController(param_1);
    if ((IVar3 != 0) &&
       (uVar2 = _objc_opt_respondsToSelector(IVar3,PTR_s_URL_0013f438), (uVar2 & 1) != 0)) {
      IVar3 = _objc_msgSend(IVar3,PTR_s_URL_0013f438);
      uVar4 = _objc_opt_class(PTR__OBJC_CLASS___NSURL_00141888);
      uVar2 = _objc_opt_isKindOfClass(IVar3,uVar4);
      if ((uVar2 & 1) != 0) {
        IVar3 = (*(code *)PTR__objc_retain_00124190)(IVar3);
        return IVar3;
      }
    }
  }
  return 0;
}

