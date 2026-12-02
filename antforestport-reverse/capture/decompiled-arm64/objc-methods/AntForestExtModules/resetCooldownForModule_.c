
/* WARNING: Function: _objc_storeStrong replaced with injection: _objc_store_fixup */
/* WARNING: Function: _objc_retainAutoreleasedReturnValue replaced with injection:
   _objc_retain_fixup */
/* Function Stack Size: 0x18 bytes */

void AntForestExtModules::resetCooldownForModule_(ID param_1,SEL param_2,ID param_3)

{
  ID IVar1;
  
  IVar1 = objc_stub::length(param_3);
  if (IVar1 != 0) {
    IVar1 = lastRun(param_1);
    objc_stub::removeObjectForKey_(IVar1,param_3);
    (*(code *)PTR__objc_release_00124188)(IVar1);
    IVar1 = daily(param_1);
    objc_stub::removeObjectForKey_(IVar1,param_3);
    (*(code *)PTR__objc_release_00124188)(IVar1);
  }
  return;
}

