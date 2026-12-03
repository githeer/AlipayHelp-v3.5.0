
/* WARNING: Function: _objc_storeStrong replaced with injection: _objc_store_fixup */
/* WARNING: Function: _objc_retainAutoreleasedReturnValue replaced with injection:
   _objc_retain_fixup */
/* WARNING: Function: _objc_autoreleaseReturnValue replaced with injection: _objc_retain_fixup */
/* Function Stack Size: 0x20 bytes */

ID AntForestManager::urlForSceneCode_bridge_(ID param_1,SEL param_2,ID param_3,ID param_4)

{
  bool bVar1;
  ID IVar2;
  ID local_110;
  ID local_100;
  ID local_f0;
  ID local_e0;
  ID local_d0;
  uint local_bc;
  uint local_a8;
  ID local_a0;
  ID local_90;
  ID local_80;
  ID local_70;
  ID local_60;
  ID local_28;
  
  local_110 = effectiveUrlForBridge_(param_1,param_4);
  bVar1 = false;
  local_a8 = 0;
  if (local_110 != 0) {
    IVar2 = objc_stub::containsString_(local_110,&cf_180020010001279274);
    local_bc = 1;
    bVar1 = (IVar2 & 1) == 0;
    if (bVar1) {
      local_60 = objc_stub::lowercaseString(local_110);
      IVar2 = objc_stub::containsString_(local_60,&cf_lotterymachine);
      local_bc = (uint)IVar2;
    }
    local_a8 = local_bc;
  }
  if (bVar1) {
    (*(code *)PTR__objc_release_00124188)(local_60);
  }
  IVar2 = objc_stub::containsString_(param_3,&cf_ACTIVITY_DRAW);
  if ((IVar2 & 1) == 0) {
    IVar2 = objc_stub::containsString_(param_3,&cf_DRAW);
    if (((IVar2 & 1) == 0) &&
       (IVar2 = objc_stub::containsString_(param_3,&cf_LOTTERY), (IVar2 & 1) == 0)) {
      IVar2 = objc_stub::containsString_(param_3,&cf_MONOPOLY);
      if (((IVar2 & 1) == 0) &&
         (IVar2 = objc_stub::containsString_(param_3,&cf_HSDWY), (IVar2 & 1) == 0)) {
        bVar1 = local_110 == 0;
        if (bVar1) {
          local_110 = effectiveUrlForSceneCode_(param_1,param_3);
          local_a0 = local_110;
        }
        local_28 = (*(code *)PTR__objc_retain_00124190)(local_110);
        if (bVar1) {
          (*(code *)PTR__objc_release_00124188)(local_a0);
        }
      }
      else {
        IVar2 = monopolyH5Url(param_1);
        bVar1 = false;
        if (IVar2 == 0) {
          bVar1 = local_110 == 0;
          if (bVar1) {
            local_100 = effectiveUrlForSceneCode_(param_1,0x12c4d8);
            local_90 = local_100;
          }
          else {
            local_100 = local_110;
          }
          local_f0 = local_100;
        }
        else {
          local_f0 = IVar2;
        }
        local_28 = (*(code *)PTR__objc_retain_00124190)(local_f0);
        if (bVar1) {
          (*(code *)PTR__objc_release_00124188)(local_90);
        }
        (*(code *)PTR__objc_release_00124188)(IVar2);
      }
    }
    else if ((local_a8 & 1) == 0) {
      IVar2 = lotteryH5Url(param_1);
      if (IVar2 == 0) {
        local_e0 = effectiveUrlForSceneCode_(param_1,0x12c4b8);
        local_80 = local_e0;
      }
      else {
        local_e0 = IVar2;
      }
      local_28 = (*(code *)PTR__objc_retain_00124190)(local_e0);
      if (IVar2 == 0) {
        (*(code *)PTR__objc_release_00124188)(local_80);
      }
      (*(code *)PTR__objc_release_00124188)(IVar2);
    }
    else {
      local_28 = (*(code *)PTR__objc_retain_00124190)(local_110);
    }
  }
  else if ((local_a8 & 1) == 0) {
    IVar2 = lotteryH5Url(param_1);
    if (IVar2 == 0) {
      local_d0 = effectiveUrlForSceneCode_(param_1,0x12c498);
      local_70 = local_d0;
    }
    else {
      local_d0 = IVar2;
    }
    local_28 = (*(code *)PTR__objc_retain_00124190)(local_d0);
    if (IVar2 == 0) {
      (*(code *)PTR__objc_release_00124188)(local_70);
    }
    (*(code *)PTR__objc_release_00124188)(IVar2);
  }
  else {
    local_28 = (*(code *)PTR__objc_retain_00124190)(local_110);
  }
  return local_28;
}

