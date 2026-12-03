
/* WARNING: Function: _objc_storeStrong replaced with injection: _objc_store_fixup */
/* WARNING: Function: _objc_retainAutoreleasedReturnValue replaced with injection:
   _objc_retain_fixup */
/* Function Stack Size: 0x18 bytes */

bool AntForestExtModules::hasBridgeForModule_(ID param_1,SEL param_2,ID param_3)

{
  bool bVar1;
  uint uVar2;
  ID IVar3;
  ID self;
  byte local_11;
  
  IVar3 = bridges(param_1);
  self = objc_stub::objectForKey_(IVar3,param_3);
  (*(code *)PTR__objc_release_00124188)(IVar3);
  if (self == 0) {
    local_11 = 0;
    goto LAB_000d8300;
  }
  uVar2 = _objc_opt_respondsToSelector(self,PTR_s_contentView_0013f7e8);
  if ((uVar2 & 1) != 0) {
    IVar3 = _objc_msgSend(self,PTR_s_contentView_0013f7e8);
    if (IVar3 == 0) {
      local_11 = 0;
      bVar1 = true;
    }
    else {
      uVar2 = _objc_opt_respondsToSelector(IVar3,PTR_s_webView_00141650);
      if ((uVar2 & 1) != 0) {
        IVar3 = _objc_msgSend(IVar3,PTR_s_webView_00141650);
        if (IVar3 == 0) {
          local_11 = 0;
        }
        bVar1 = true;
        if (IVar3 == 0) goto LAB_000d8284;
      }
      bVar1 = false;
    }
LAB_000d8284:
    if (bVar1) goto LAB_000d8300;
  }
  local_11 = 1;
LAB_000d8300:
  return local_11 & 1;
}

