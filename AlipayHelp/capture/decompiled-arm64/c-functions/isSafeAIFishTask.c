
/* WARNING: Function: _objc_storeStrong replaced with injection: _objc_store_fixup */
/* WARNING: Function: _objc_retainAutoreleasedReturnValue replaced with injection:
   _objc_retain_fixup */

byte _isSafeAIFishTask(ID param_1,ID param_2)

{
  ID IVar1;
  ID self;
  ID IVar2;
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
    self = (*(code *)PTR__objc_retain_00124190)(local_70);
    if (param_2 != 0) {
      (*(code *)PTR__objc_release_00124188)(local_48);
    }
    IVar2 = objc_stub::containsString_(IVar1,&cf_kuaishou);
    if (((((((IVar2 & 1) == 0) &&
           (IVar2 = objc_stub::containsString_(self,&cf__Kb), (IVar2 & 1) == 0)) &&
          (IVar2 = objc_stub::containsString_(IVar1,&cf_xianyu), (IVar2 & 1) == 0)) &&
         (((IVar2 = objc_stub::containsString_(self,&cf__), (IVar2 & 1) == 0 &&
           (IVar2 = objc_stub::containsString_(self,&cfstringStruct_00133bf8), (IVar2 & 1) == 0)) &&
          ((IVar2 = objc_stub::containsString_(IVar1,&cf_zhuanhua), (IVar2 & 1) == 0 &&
           ((IVar2 = objc_stub::containsString_(IVar1,&cf_cnxdy), (IVar2 & 1) == 0 &&
            (IVar2 = objc_stub::containsString_(self,&cf_Q_), (IVar2 & 1) == 0)))))))) &&
        (IVar2 = objc_stub::containsString_(self,&cf_Sb__), (IVar2 & 1) == 0)) &&
       (((IVar2 = objc_stub::containsString_(self,&cf_s), (IVar2 & 1) == 0 &&
         (IVar2 = objc_stub::containsString_(self,&cf__), (IVar2 & 1) == 0)) &&
        (IVar2 = objc_stub::containsString_(self,&cf_N_), (IVar2 & 1) == 0)))) {
      IVar2 = objc_stub::containsString_(IVar1,&cf_aifish);
      if ((((IVar2 & 1) == 0) &&
          (IVar1 = objc_stub::containsString_(IVar1,&cf_touch_fish), (IVar1 & 1) == 0)) &&
         (IVar1 = objc_stub::containsString_(self,&cf_xd_), (IVar1 & 1) == 0)) {
        local_11 = _isSafeRewardTask(param_1,param_2);
        local_11 = local_11 & 1;
      }
      else {
        local_11 = 1;
      }
    }
    else {
      local_11 = 0;
    }
  }
  return local_11;
}

