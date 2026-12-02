
/* WARNING: Function: _objc_storeStrong replaced with injection: _objc_store_fixup */
/* WARNING: Function: _objc_retainAutoreleasedReturnValue replaced with injection:
   _objc_retain_fixup */

byte _isPkOrChallengeURL(ID param_1)

{
  ID IVar1;
  ID self;
  byte local_34;
  byte local_11;
  
  if (param_1 == 0) {
    local_11 = 0;
  }
  else {
    IVar1 = objc_stub::absoluteString(param_1);
    self = objc_stub::lowercaseString(IVar1);
    (*(code *)PTR__objc_release_00124188)(IVar1);
    IVar1 = objc_stub::containsString_(self,&cf_pvphome);
    local_34 = 1;
    if ((IVar1 & 1) == 0) {
      IVar1 = objc_stub::containsString_(self,&cf_pvprecord);
      local_34 = 1;
      if ((IVar1 & 1) == 0) {
        IVar1 = objc_stub::containsString_(self,&cf_pkcontest);
        local_34 = 1;
        if ((IVar1 & 1) == 0) {
          IVar1 = objc_stub::containsString_(self,&cf_pkfind);
          local_34 = 1;
          if ((IVar1 & 1) == 0) {
            IVar1 = objc_stub::containsString_(self,&cf_pkrank);
            local_34 = 1;
            if ((IVar1 & 1) == 0) {
              IVar1 = objc_stub::containsString_(self,&cf_challenge);
              local_34 = 1;
              if ((IVar1 & 1) == 0) {
                IVar1 = objc_stub::containsString_(self,&cf_arena);
                local_34 = (byte)IVar1;
              }
            }
          }
        }
      }
    }
    local_11 = local_34 & 1;
  }
  return local_11;
}

