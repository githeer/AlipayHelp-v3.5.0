
/* WARNING: Function: _objc_retainAutoreleasedReturnValue replaced with injection:
   _objc_retain_fixup */

long_long _AFStepSimulatorValue(long_long param_1)

{
  ID IVar1;
  long_long lVar2;
  
  IVar1 = AFStepSimulator::shared((ID)PTR_AFStepSimulator_001417c0);
  lVar2 = AFStepSimulator::simulatedStepForRealStep_(IVar1,param_1);
  (*(code *)PTR__objc_release_00124188)(IVar1);
  return lVar2;
}

