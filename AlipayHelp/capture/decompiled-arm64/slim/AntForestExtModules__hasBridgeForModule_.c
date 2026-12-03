bool AntForestExtModules::hasBridgeForModule_(ID param_1,SEL param_2,ID param_3)
{
  IVar3 = bridges(param_1);
  self = objc_stub::objectForKey_(IVar3,param_3);
  if (self == 0) {
    goto LAB_000d8300;
  }
  uVar2 = _objc_opt_respondsToSelector(self,PTR_s_contentView_0013f7e8);
  if ((uVar2 & 1) != 0) {
    IVar3 = _objc_msgSend(self,PTR_s_contentView_0013f7e8);
    if (IVar3 == 0) {
      bVar1 = true;
    }
    else {
      uVar2 = _objc_opt_respondsToSelector(IVar3,PTR_s_webView_00141650);
      if ((uVar2 & 1) != 0) {
        IVar3 = _objc_msgSend(IVar3,PTR_s_webView_00141650);
        if (IVar3 == 0) {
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