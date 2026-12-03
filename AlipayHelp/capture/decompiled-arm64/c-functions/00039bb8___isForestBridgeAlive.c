
/* WARNING: Function: _objc_storeStrong replaced with injection: _objc_store_fixup */
/* WARNING: Function: _objc_retainAutoreleasedReturnValue replaced with injection:
   _objc_retain_fixup */

byte _isForestBridgeAlive(ID param_1)

{
  bool bVar1;
  uint uVar2;
  ID IVar3;
  byte local_11;
  
  if (param_1 == 0) {
    local_11 = 0;
    goto LAB_00039dac;
  }
  uVar2 = _objc_opt_respondsToSelector(param_1,PTR_s_contentView_0013f7e8);
  if ((uVar2 & 1) != 0) {
    IVar3 = _objc_msgSend(param_1,PTR_s_contentView_0013f7e8);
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
        if (IVar3 == 0) goto LAB_00039d30;
      }
      bVar1 = false;
    }
LAB_00039d30:
    if (bVar1) goto LAB_00039dac;
  }
  local_11 = 1;
LAB_00039dac:
  return local_11 & 1;
}

