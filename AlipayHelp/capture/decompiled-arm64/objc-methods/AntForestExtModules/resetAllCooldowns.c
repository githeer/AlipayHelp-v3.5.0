
/* WARNING: Function: _objc_retainAutoreleasedReturnValue replaced with injection:
   _objc_retain_fixup */
/* Function Stack Size: 0x10 bytes */

void AntForestExtModules::resetAllCooldowns(ID param_1,SEL param_2)

{
  ID IVar1;
  
  IVar1 = lastRun(param_1);
  objc_stub::removeAllObjects(IVar1);
  (*(code *)PTR__objc_release_00124188)(IVar1);
  IVar1 = daily(param_1);
  objc_stub::removeAllObjects(IVar1);
  (*(code *)PTR__objc_release_00124188)(IVar1);
  return;
}

