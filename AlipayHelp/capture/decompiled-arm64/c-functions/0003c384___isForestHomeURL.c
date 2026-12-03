
/* WARNING: Function: _objc_storeStrong replaced with injection: _objc_store_fixup */
/* WARNING: Function: _objc_retainAutoreleasedReturnValue replaced with injection:
   _objc_retain_fixup */

byte _isForestHomeURL(ID param_1)

{
  ulong uVar1;
  ID IVar2;
  cfstringStruct *pcVar3;
  ID self;
  byte local_58;
  byte local_54;
  cfstringStruct *local_50;
  
  if (param_1 == 0) {
    return 0;
  }
  uVar1 = _isEnergyRainURL(param_1);
  if ((uVar1 & 1) != 0) {
    return 0;
  }
  IVar2 = objc_stub::absoluteString(param_1);
  pcVar3 = (cfstringStruct *)objc_stub::lowercaseString(IVar2);
  if (pcVar3 == (cfstringStruct *)0x0) {
    local_50 = &cf___;
  }
  else {
    local_50 = pcVar3;
  }
  self = (*(code *)PTR__objc_retain_00124190)(local_50);
  (*(code *)PTR__objc_release_00124188)(pcVar3);
  (*(code *)PTR__objc_release_00124188)(IVar2);
  IVar2 = objc_stub::containsString_(self,&cf_exchange_html);
  if ((((IVar2 & 1) != 0) ||
      (IVar2 = objc_stub::containsString_(self,&cf_listrank_html), (IVar2 & 1) != 0)) ||
     (IVar2 = objc_stub::containsString_(self,&cf_cert_html), (IVar2 & 1) != 0)) {
    return 0;
  }
  IVar2 = objc_stub::containsString_(self,&cf_pk);
  if ((((IVar2 & 1) != 0) ||
      (IVar2 = objc_stub::containsString_(self,&cf_challenge), (IVar2 & 1) != 0)) ||
     ((IVar2 = objc_stub::containsString_(self,&cf_pvp), (IVar2 & 1) != 0 ||
      ((IVar2 = objc_stub::containsString_(self,&cf_arena), (IVar2 & 1) != 0 ||
       (IVar2 = objc_stub::containsString_(self,&cf_rank), (IVar2 & 1) != 0)))))) {
    return 0;
  }
  IVar2 = objc_stub::containsString_(self,&cf_180020010001247580);
  if ((IVar2 & 1) != 0) {
    IVar2 = objc_stub::containsString_(self,&cf_home_html);
    local_54 = 1;
    if ((IVar2 & 1) != 0) goto LAB_0003c620;
  }
  IVar2 = objc_stub::containsString_(self,&cf_60000002);
  local_58 = 0;
  if ((IVar2 & 1) != 0) {
    IVar2 = objc_stub::containsString_(self,&cf_home_html);
    local_58 = (byte)IVar2;
  }
  local_54 = local_58;
LAB_0003c620:
  return local_54 & 1;
}

