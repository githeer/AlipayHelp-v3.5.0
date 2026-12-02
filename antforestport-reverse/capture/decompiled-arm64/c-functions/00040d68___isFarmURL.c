
/* WARNING: Function: _objc_storeStrong replaced with injection: _objc_store_fixup */
/* WARNING: Function: _objc_retainAutoreleasedReturnValue replaced with injection:
   _objc_retain_fixup */

byte _isFarmURL(ID param_1)

{
  bool bVar1;
  ID IVar2;
  ID self;
  byte local_44;
  byte local_11;
  
  if (param_1 == 0) {
    local_11 = 0;
  }
  else {
    bVar1 = AntForestManager::isManorURL_((ID)PTR_AntForestManager_001416e8,param_1);
    if ((bVar1 & 1) == 0) {
      IVar2 = objc_stub::absoluteString(param_1);
      self = objc_stub::lowercaseString(IVar2);
      (*(code *)PTR__objc_release_00124188)(IVar2);
      IVar2 = objc_stub::containsString_(self,&cf_66666674);
      if (((((IVar2 & 1) == 0) &&
           (IVar2 = objc_stub::containsString_(self,&cf_2017090512380701), (IVar2 & 1) == 0)) &&
          (IVar2 = objc_stub::containsString_(self,&cf_antfarm), (IVar2 & 1) == 0)) &&
         (IVar2 = objc_stub::containsString_(self,&cf_ant_farm), (IVar2 & 1) == 0)) {
        IVar2 = objc_stub::containsString_(self,&cf_alipayfarm);
        local_44 = 1;
        if ((IVar2 & 1) == 0) {
          IVar2 = objc_stub::containsString_(self,&cf_tmfarm);
          local_44 = 1;
          if ((IVar2 & 1) == 0) {
            IVar2 = objc_stub::containsString_(self,&cf_babafarm);
            local_44 = 1;
            if ((IVar2 & 1) == 0) {
              IVar2 = objc_stub::containsString_(self,&cf_orchard);
              local_44 = 1;
              if ((IVar2 & 1) == 0) {
                IVar2 = objc_stub::containsString_(self,&cf_180020010001263018);
                local_44 = 1;
                if ((IVar2 & 1) == 0) {
                  IVar2 = objc_stub::containsString_(self,&cf_68687599);
                  local_44 = (byte)IVar2;
                }
              }
            }
          }
        }
        local_11 = local_44 & 1;
      }
      else {
        local_11 = 0;
      }
    }
    else {
      local_11 = 0;
    }
  }
  return local_11;
}

