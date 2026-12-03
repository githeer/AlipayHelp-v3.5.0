
/* WARNING: Function: _objc_storeStrong replaced with injection: _objc_store_fixup */
/* WARNING: Function: _objc_retainAutoreleasedReturnValue replaced with injection:
   _objc_retain_fixup */
/* WARNING: Function: _objc_autoreleaseReturnValue replaced with injection: _objc_retain_fixup */

undefined8 _AFXExtBodyForModule(ID param_1)

{
  ID IVar1;
  undefined8 local_18;
  
  IVar1 = objc_stub::isEqualToString_(param_1,&cf_goldenbean);
  if ((IVar1 & 1) == 0) {
    IVar1 = objc_stub::isEqualToString_(param_1,&cf_antstall);
    if ((IVar1 & 1) == 0) {
      IVar1 = objc_stub::isEqualToString_(param_1,&cf_sports);
      if ((IVar1 & 1) == 0) {
        IVar1 = objc_stub::isEqualToString_(param_1,&cf_neverland);
        if ((IVar1 & 1) == 0) {
          IVar1 = objc_stub::isEqualToString_(param_1,&cf_loanpromo);
          if ((IVar1 & 1) == 0) {
            IVar1 = objc_stub::isEqualToString_(param_1,&cf_reading);
            if ((IVar1 & 1) == 0) {
              IVar1 = objc_stub::isEqualToString_(param_1,&cf_manor_game);
              if ((IVar1 & 1) == 0) {
                IVar1 = objc_stub::isEqualToString_(param_1,&cf_dodo);
                if ((IVar1 & 1) == 0) {
                  IVar1 = objc_stub::isEqualToString_(param_1,&cf_sesame);
                  if ((IVar1 & 1) == 0) {
                    local_18 = 0;
                  }
                  else {
                    local_18 = _AFXExtJSSesame();
                  }
                }
                else {
                  local_18 = _AFXExtJSDodo();
                }
              }
              else {
                local_18 = _AFXExtJSManorGame();
              }
            }
            else {
              local_18 = _AFXExtJSReading();
            }
          }
          else {
            local_18 = _AFXExtJSLoanpromo();
          }
        }
        else {
          local_18 = _AFXExtJSNeverland();
        }
      }
      else {
        local_18 = _AFXExtJSSports();
      }
    }
    else {
      local_18 = _AFXExtJSAntstall();
    }
  }
  else {
    local_18 = _AFXExtJSGoldenbean();
  }
  return local_18;
}

