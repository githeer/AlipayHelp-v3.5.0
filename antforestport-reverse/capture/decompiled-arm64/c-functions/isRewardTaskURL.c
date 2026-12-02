
/* WARNING: Function: _objc_storeStrong replaced with injection: _objc_store_fixup */
/* WARNING: Function: _objc_retainAutoreleasedReturnValue replaced with injection:
   _objc_retain_fixup */

byte _isRewardTaskURL(ID param_1)

{
  ulong uVar1;
  ID IVar2;
  ID self;
  byte local_34;
  byte local_11;
  
  if (param_1 == 0) {
    local_11 = 0;
  }
  else {
    uVar1 = _isEnergyRainURL(param_1);
    if ((uVar1 & 1) == 0) {
      uVar1 = _isForestHomeURL(param_1);
      if ((uVar1 & 1) == 0) {
        uVar1 = _isLotteryURL(param_1);
        if ((uVar1 & 1) == 0) {
          IVar2 = objc_stub::absoluteString(param_1);
          self = objc_stub::lowercaseString(IVar2);
          (*(code *)PTR__objc_release_00124188)(IVar2);
          IVar2 = objc_stub::containsString_(self,&cf_lottery);
          local_34 = 1;
          if ((IVar2 & 1) == 0) {
            IVar2 = objc_stub::containsString_(self,&cf_draw);
            local_34 = 1;
            if ((IVar2 & 1) == 0) {
              IVar2 = objc_stub::containsString_(self,&cf_vitality);
              local_34 = 1;
              if ((IVar2 & 1) == 0) {
                IVar2 = objc_stub::containsString_(self,&cf_exchange_html);
                local_34 = (byte)IVar2;
              }
            }
          }
          local_11 = local_34 & 1;
        }
        else {
          local_11 = 0;
        }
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

