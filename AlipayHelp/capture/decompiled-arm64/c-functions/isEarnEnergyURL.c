
/* WARNING: Function: _objc_storeStrong replaced with injection: _objc_store_fixup */
/* WARNING: Function: _objc_retainAutoreleasedReturnValue replaced with injection:
   _objc_retain_fixup */

uint _isEarnEnergyURL(ID param_1)

{
  ID IVar1;
  ID self;
  uint local_24;
  
  IVar1 = objc_stub::absoluteString(param_1);
  self = objc_stub::lowercaseString(IVar1);
  (*(code *)PTR__objc_release_00124188)(IVar1);
  IVar1 = objc_stub::containsString_(self,&cf_forcewhackmole_y);
  local_24 = 1;
  if ((IVar1 & 1) == 0) {
    IVar1 = objc_stub::containsString_(self,&cf_whackmole);
    local_24 = 1;
    if ((IVar1 & 1) == 0) {
      IVar1 = objc_stub::containsString_(self,&cf_earnenergy);
      local_24 = 1;
      if ((IVar1 & 1) == 0) {
        IVar1 = objc_stub::containsString_(self,&cf_earn_energy);
        local_24 = 1;
        if ((IVar1 & 1) == 0) {
          IVar1 = objc_stub::containsString_(self,&cf_earn_html);
          local_24 = (uint)IVar1;
        }
      }
    }
  }
  return local_24 & 1;
}

