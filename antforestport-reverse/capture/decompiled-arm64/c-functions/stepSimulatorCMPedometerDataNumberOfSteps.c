
/* WARNING: Function: _objc_storeStrong replaced with injection: _objc_store_fixup */
/* WARNING: Function: _objc_retainAutoreleasedReturnValue replaced with injection:
   _objc_retain_fixup */
/* WARNING: Function: _objc_autoreleaseReturnValue replaced with injection: _objc_retain_fixup */

undefined8 _stepSimulatorCMPedometerDataNumberOfSteps(undefined8 param_1,undefined8 param_2)

{
  bool bVar1;
  bool bVar2;
  ulong uVar3;
  ID IVar4;
  ID IVar5;
  long_long lVar6;
  ID local_90;
  undefined8 local_80;
  ID local_60;
  undefined8 local_38;
  undefined8 local_18;
  
  bVar1 = _originalCMPedometerDataNumberOfSteps == (code *)0x0;
  if (bVar1) {
    local_80 = 0;
  }
  else {
    local_80 = (*_originalCMPedometerDataNumberOfSteps)(param_1,param_2);
    local_38 = local_80;
  }
  local_90 = (*(code *)PTR__objc_retain_00124190)(local_80);
  if (!bVar1) {
    (*(code *)PTR__objc_release_00124188)(local_38);
  }
  uVar3 = _objc_opt_respondsToSelector(local_90,PTR_s_integerValue_0013fd28);
  if ((uVar3 & 1) == 0) {
    local_18 = (*(code *)PTR__objc_retain_00124190)(local_90);
  }
  else {
    IVar4 = AFStepSimulator::shared((ID)PTR_AFStepSimulator_001417c0);
    IVar5 = objc_stub::integerValue(local_90);
    lVar6 = _AFStepSimulatorValue(IVar5);
    AFStepSimulator::reportReadFrom_realStep_simulatedStep_(IVar4,0x136af8,IVar5,lVar6);
    bVar2 = AFStepSimulator::enabled(IVar4);
    bVar1 = (bVar2 & 1) == 0;
    if (!bVar1) {
      local_90 = NSNumber::numberWithInteger_((ID)PTR__OBJC_CLASS___NSNumber_001417d0,lVar6);
      local_60 = local_90;
    }
    local_18 = (*(code *)PTR__objc_retain_00124190)(local_90);
    if (!bVar1) {
      (*(code *)PTR__objc_release_00124188)(local_60);
    }
  }
  return local_18;
}

