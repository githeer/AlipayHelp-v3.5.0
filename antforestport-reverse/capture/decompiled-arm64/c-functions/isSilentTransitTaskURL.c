
/* WARNING: Function: _objc_storeStrong replaced with injection: _objc_store_fixup */
/* WARNING: Function: _objc_retainAutoreleasedReturnValue replaced with injection:
   _objc_retain_fixup */

byte _isSilentTransitTaskURL(ID param_1)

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
    IVar1 = objc_stub::containsString_(self,&cf_starlink);
    local_34 = 1;
    if ((IVar1 & 1) == 0) {
      IVar1 = objc_stub::containsString_(self,&cf_market_m_taobao_com);
      local_34 = 1;
      if ((IVar1 & 1) == 0) {
        IVar1 = objc_stub::containsString_(self,&cf_taobao_com);
        local_34 = 1;
        if ((IVar1 & 1) == 0) {
          IVar1 = objc_stub::containsString_(self,&cf_tmall_com);
          local_34 = 1;
          if ((IVar1 & 1) == 0) {
            IVar1 = objc_stub::containsString_(self,&cf_tb_cn);
            local_34 = 1;
            if ((IVar1 & 1) == 0) {
              IVar1 = objc_stub::containsString_(self,&cf_wakeup_transit);
              local_34 = 1;
              if ((IVar1 & 1) == 0) {
                IVar1 = objc_stub::containsString_(self,&cf_taobaoqiandao);
                local_34 = 1;
                if ((IVar1 & 1) == 0) {
                  IVar1 = objc_stub::containsString_(self,&cf_qiandao);
                  local_34 = 1;
                  if ((IVar1 & 1) == 0) {
                    IVar1 = objc_stub::containsString_(self,&cf_daoliu);
                    local_34 = (byte)IVar1;
                  }
                }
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

