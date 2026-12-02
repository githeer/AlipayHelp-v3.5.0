
/* WARNING: Function: _objc_storeStrong replaced with injection: _objc_store_fixup */
/* WARNING: Function: _objc_retainAutoreleasedReturnValue replaced with injection:
   _objc_retain_fixup */
/* Function Stack Size: 0x20 bytes */

bool AntForestExtModules::cooldownPassedForModule_now_
               (ID param_1,SEL param_2,ID param_3,double param_4)

{
  ID IVar1;
  ID IVar2;
  ID IVar3;
  ID IVar4;
  double extraout_d0;
  bool local_11;
  
  IVar1 = lastRun(param_1);
  IVar2 = objc_stub::objectForKeyedSubscript_(IVar1,param_3);
  (*(code *)PTR__objc_release_00124188)(IVar1);
  if (IVar2 == 0) {
    local_11 = true;
  }
  else {
    objc_stub::doubleValue(IVar2);
    if (1800.0 <= param_4 - extraout_d0) {
      IVar1 = daily(param_1);
      IVar2 = objc_stub::objectForKeyedSubscript_(IVar1,param_3);
      (*(code *)PTR__objc_release_00124188)(IVar1);
      IVar1 = objc_stub::objectForKeyedSubscript_(IVar2,&cf_day);
      IVar3 = todayKey(param_1);
      IVar4 = objc_stub::isEqualToString_(IVar1);
      local_11 = false;
      if ((IVar4 & 1) != 0) {
        IVar2 = objc_stub::objectForKeyedSubscript_(IVar2,&cf_count);
        IVar4 = objc_stub::integerValue(IVar2);
        local_11 = 0xb < (long)IVar4;
        (*(code *)PTR__objc_release_00124188)(IVar2);
      }
      (*(code *)PTR__objc_release_00124188)(IVar3);
      (*(code *)PTR__objc_release_00124188)(IVar1);
      local_11 = !local_11;
    }
    else {
      local_11 = false;
    }
  }
  return (uint)local_11;
}

