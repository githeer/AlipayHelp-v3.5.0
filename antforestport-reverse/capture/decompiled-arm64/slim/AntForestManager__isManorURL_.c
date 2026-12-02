bool AntForestManager::isManorURL_(ID param_1,SEL param_2,ID param_3)
{
  if (param_3 == 0) {
  }
  else {
    IVar1 = objc_stub::absoluteString(param_3);
    self = objc_stub::lowercaseString(IVar1);
    IVar1 = objc_stub::containsString_(self,&cf_180020010001247580);
    if (((IVar1 & 1) == 0) &&
       (IVar1 = objc_stub::containsString_(self,&cf_home_html), (IVar1 & 1) == 0)) {
      IVar1 = objc_stub::containsString_(self,&cf_180020010001263018);
      if (((((IVar1 & 1) == 0) &&
           (IVar1 = objc_stub::containsString_(self,&cf_68687599), (IVar1 & 1) == 0)) &&
          (IVar1 = objc_stub::containsString_(self,&cf_babafarm), (IVar1 & 1) == 0)) &&
         (IVar1 = objc_stub::containsString_(self,&cf_alipayfarm), (IVar1 & 1) == 0)) {
        IVar1 = objc_stub::containsString_(self,&cf_2021003115672468);
        if (((IVar1 & 1) == 0) &&
           (IVar1 = objc_stub::containsString_(self,&cf_antocean), (IVar1 & 1) == 0)) {
          IVar1 = objc_stub::containsString_(self,&cf_66666674);
          local_54 = 1;
          if ((IVar1 & 1) == 0) {
            IVar1 = objc_stub::containsString_(self,&cf_2017090512380701);
            local_54 = 1;
            if ((IVar1 & 1) == 0) {
              IVar1 = objc_stub::containsString_(self,&cf_antfarm);
              local_54 = 1;
              if ((IVar1 & 1) == 0) {
                IVar1 = objc_stub::containsString_(self,&cf_ant_farm);
                local_54 = (byte)IVar1;
              }
            }
          }
          local_11 = local_54 & 1;
        }
        else {
        }
      }
      else {
      }
    }
    else {
    }
  }
  return (uint)local_11;
}