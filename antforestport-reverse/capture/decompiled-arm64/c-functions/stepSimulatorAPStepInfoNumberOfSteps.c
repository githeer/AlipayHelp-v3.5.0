
/* WARNING: Function: _objc_storeStrong replaced with injection: _objc_store_fixup */
/* WARNING: Function: _objc_retainAutoreleasedReturnValue replaced with injection:
   _objc_retain_fixup */

long_long _stepSimulatorAPStepInfoNumberOfSteps(undefined8 param_1,undefined8 param_2)

{
  long_long lVar1;
  ID IVar2;
  long_long local_48;
  
  if (_originalAPStepInfoNumberOfSteps == (code *)0x0) {
    local_48 = 0;
  }
  else {
    local_48 = (*_originalAPStepInfoNumberOfSteps)(param_1,param_2);
  }
  lVar1 = _AFStepSimulatorValue(local_48);
  IVar2 = AFStepSimulator::shared((ID)PTR_AFStepSimulator_001417c0);
  AFStepSimulator::reportReadFrom_realStep_simulatedStep_(IVar2,0x136ab8,local_48,lVar1);
  (*(code *)PTR__objc_release_00124188)(IVar2);
  return lVar1;
}

