
/* WARNING: Function: _objc_storeStrong replaced with injection: _objc_store_fixup */
/* WARNING: Function: _objc_retainAutoreleasedReturnValue replaced with injection:
   _objc_retain_fixup */

byte _isSafeOceanTask(ID param_1,ID param_2)

{
  ID IVar1;
  ID IVar2;
  ID IVar3;
  cfstringStruct *local_70;
  cfstringStruct *local_48;
  byte local_11;
  
  IVar1 = objc_stub::length(param_1);
  if (IVar1 == 0) {
    local_11 = 0;
  }
  else {
    IVar1 = objc_stub::lowercaseString(param_1);
    if (param_2 == 0) {
      local_70 = &cf___;
    }
    else {
      local_70 = (cfstringStruct *)objc_stub::lowercaseString(param_2);
      local_48 = local_70;
    }
    IVar2 = (*(code *)PTR__objc_retain_00124190)(local_70);
    if (param_2 != 0) {
      (*(code *)PTR__objc_release_00124188)(local_48);
    }
    IVar3 = objc_stub::containsString_(IVar2,&cf__U_);
    if (((IVar3 & 1) == 0) &&
       (IVar3 = objc_stub::containsString_(IVar1,&cf_jingxi), (IVar3 & 1) == 0)) {
      IVar3 = objc_stub::containsString_(IVar2,&cf_eQeHrOb0W);
      if ((IVar3 & 1) == 0) {
        IVar3 = objc_stub::containsString_(IVar1,&cf_dati);
        if (((IVar3 & 1) == 0) &&
           (IVar3 = objc_stub::containsString_(IVar2,&cf_T_), (IVar3 & 1) == 0)) {
          IVar3 = objc_stub::containsString_(IVar1,&cf_rubbish);
          if (((IVar3 & 1) == 0) &&
             (IVar3 = objc_stub::containsString_(IVar2,&cf_W>W), (IVar3 & 1) == 0)) {
            IVar3 = objc_stub::containsString_(IVar1,&cf_visisit);
            if (((((IVar3 & 1) == 0) &&
                 (IVar3 = objc_stub::containsString_(IVar1,&cf_consecutive), (IVar3 & 1) == 0)) &&
                (IVar3 = objc_stub::containsString_(IVar2,&cf__), (IVar3 & 1) == 0)) &&
               (IVar3 = objc_stub::containsString_(IVar2,&cf_3), (IVar3 & 1) == 0)) {
              IVar3 = objc_stub::containsString_(IVar1,&cf_yxzy);
              if (((IVar3 & 1) == 0) &&
                 (IVar3 = objc_stub::containsString_(IVar2,&cf_nfbW), (IVar3 & 1) == 0)) {
                IVar3 = objc_stub::containsString_(IVar1,&cf_hydrw);
                if (((IVar3 & 1) == 0) &&
                   ((IVar3 = objc_stub::containsString_(IVar2,&cf_s), (IVar3 & 1) == 0 &&
                    (IVar2 = objc_stub::containsString_(IVar2,&cf_N_S8nb), (IVar2 & 1) == 0)))) {
                  IVar2 = objc_stub::hasPrefix_(IVar1,&cf_daoliu_);
                  if (((IVar2 & 1) == 0) &&
                     (IVar2 = objc_stub::containsString_(IVar1,&cf_daoliu), (IVar2 & 1) == 0)) {
                    IVar2 = objc_stub::containsString_(IVar1,&cf_game);
                    if (((IVar2 & 1) == 0) ||
                       (IVar1 = objc_stub::containsString_(IVar1,&cf_daoliu), (IVar1 & 1) != 0)) {
                      local_11 = _isSafeRewardTask(param_1,param_2);
                      local_11 = local_11 & 1;
                    }
                    else {
                      local_11 = 0;
                    }
                  }
                  else {
                    local_11 = 1;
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

