
/* WARNING: Function: _objc_storeStrong replaced with injection: _objc_store_fixup */
/* WARNING: Function: _objc_retainAutoreleasedReturnValue replaced with injection:
   _objc_retain_fixup */
/* WARNING: Function: _objc_autoreleaseReturnValue replaced with injection: _objc_retain_fixup */
/* Function Stack Size: 0x18 bytes */

ID AntForestManager::effectiveUrlForBridge_(ID param_1,SEL param_2,ID param_3)

{
  bool bVar1;
  bool bVar2;
  uint uVar3;
  ID IVar4;
  ID IVar5;
  undefined8 uVar6;
  ID IVar7;
  ID IVar8;
  ID local_f8;
  bool local_61;
  ID local_60;
  ID local_28;
  
  if (param_3 == 0) {
    return 0;
  }
  uVar3 = _objc_opt_respondsToSelector(param_3,PTR_s_contentView_0013f7e8);
  local_61 = (uVar3 & 1) == 0;
  if (local_61) {
    local_f8 = 0;
  }
  else {
    local_f8 = _objc_msgSend(param_3,PTR_s_contentView_0013f7e8);
    local_60 = local_f8;
  }
  local_61 = !local_61;
  IVar4 = (*(code *)PTR__objc_retain_00124190)(local_f8);
  if (local_61) {
    (*(code *)PTR__objc_release_00124188)(local_60);
  }
  uVar3 = _objc_opt_respondsToSelector(IVar4,PTR_s_url_00140e80);
  if ((uVar3 & 1) != 0) {
    IVar5 = _objc_msgSend(IVar4,PTR_s_url_00140e80);
    uVar6 = _objc_opt_class(PTR__OBJC_CLASS___NSURL_00141888);
    uVar3 = _objc_opt_isKindOfClass(IVar5,uVar6);
    bVar2 = false;
    if ((uVar3 & 1) != 0) {
      IVar7 = objc_stub::absoluteString(IVar5);
      IVar8 = objc_stub::length(IVar7);
      bVar2 = IVar8 != 0;
      (*(code *)PTR__objc_release_00124188)(IVar7);
    }
    if (bVar2) {
      local_28 = objc_stub::absoluteString(IVar5);
      bVar2 = true;
    }
    else {
      uVar6 = _objc_opt_class(PTR__OBJC_CLASS___NSString_001416d0);
      uVar3 = _objc_opt_isKindOfClass(IVar5,uVar6);
      if (((uVar3 & 1) == 0) || (IVar7 = objc_stub::length(IVar5), IVar7 == 0)) {
        bVar2 = false;
      }
      else {
        local_28 = (*(code *)PTR__objc_retain_00124190)(IVar5);
        bVar2 = true;
      }
    }
    bVar1 = true;
    if (bVar2) goto LAB_0005bc3c;
  }
  uVar3 = _objc_opt_respondsToSelector(IVar4,PTR_s_URL_0013f438);
  if ((uVar3 & 1) != 0) {
    IVar5 = _objc_msgSend(IVar4,PTR_s_URL_0013f438);
    uVar6 = _objc_opt_class(PTR__OBJC_CLASS___NSURL_00141888);
    uVar3 = _objc_opt_isKindOfClass(IVar5,uVar6);
    bVar2 = false;
    if ((uVar3 & 1) != 0) {
      IVar7 = objc_stub::absoluteString(IVar5);
      IVar8 = objc_stub::length(IVar7);
      bVar2 = IVar8 != 0;
      (*(code *)PTR__objc_release_00124188)(IVar7);
    }
    if (bVar2) {
      local_28 = objc_stub::absoluteString(IVar5);
    }
    bVar1 = true;
    if (bVar2) goto LAB_0005bc3c;
  }
  uVar3 = _objc_opt_respondsToSelector(IVar4,PTR_s_webView_00141650);
  if ((uVar3 & 1) != 0) {
    IVar4 = _objc_msgSend(IVar4,PTR_s_webView_00141650);
    uVar3 = _objc_opt_respondsToSelector(IVar4,PTR_s_URL_0013f438);
    if ((uVar3 & 1) == 0) {
LAB_0005ba1c:
      bVar2 = false;
    }
    else {
      IVar4 = _objc_msgSend(IVar4,PTR_s_URL_0013f438);
      uVar6 = _objc_opt_class(PTR__OBJC_CLASS___NSURL_00141888);
      uVar3 = _objc_opt_isKindOfClass(IVar4,uVar6);
      bVar2 = false;
      if ((uVar3 & 1) != 0) {
        IVar5 = objc_stub::absoluteString(IVar4);
        IVar7 = objc_stub::length(IVar5);
        bVar2 = IVar7 != 0;
        (*(code *)PTR__objc_release_00124188)(IVar5);
      }
      if (!bVar2) goto LAB_0005ba1c;
      local_28 = objc_stub::absoluteString(IVar4);
      bVar2 = true;
    }
    bVar1 = true;
    if (bVar2) goto LAB_0005bc3c;
  }
  uVar3 = _objc_opt_respondsToSelector(param_3,PTR_s_webView_00141650);
  if ((uVar3 & 1) != 0) {
    IVar4 = _objc_msgSend(param_3,PTR_s_webView_00141650);
    uVar3 = _objc_opt_respondsToSelector(IVar4,PTR_s_URL_0013f438);
    if ((uVar3 & 1) == 0) {
LAB_0005bc10:
      bVar2 = false;
    }
    else {
      IVar4 = _objc_msgSend(IVar4,PTR_s_URL_0013f438);
      uVar6 = _objc_opt_class(PTR__OBJC_CLASS___NSURL_00141888);
      uVar3 = _objc_opt_isKindOfClass(IVar4,uVar6);
      bVar2 = false;
      if ((uVar3 & 1) != 0) {
        IVar5 = objc_stub::absoluteString(IVar4);
        IVar7 = objc_stub::length(IVar5);
        bVar2 = IVar7 != 0;
        (*(code *)PTR__objc_release_00124188)(IVar5);
      }
      if (!bVar2) goto LAB_0005bc10;
      local_28 = objc_stub::absoluteString(IVar4);
      bVar2 = true;
    }
    bVar1 = true;
    if (bVar2) goto LAB_0005bc3c;
  }
  bVar1 = false;
LAB_0005bc3c:
  if (bVar1) {
    return local_28;
  }
  return 0;
}

