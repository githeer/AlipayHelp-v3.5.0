
/* WARNING: Function: _objc_storeStrong replaced with injection: _objc_store_fixup */
/* WARNING: Function: _objc_retainAutoreleasedReturnValue replaced with injection:
   _objc_retain_fixup */
/* Function Stack Size: 0x18 bytes */

void AntForestStepSimulatorPanel::toggleEnabled_(ID param_1,SEL param_2,ID param_3)

{
  ID IVar1;
  ID IVar2;
  long_long lVar3;
  long_long lVar4;
  long_long lVar5;
  
  IVar1 = AFStepSimulator::shared((ID)PTR_AFStepSimulator_001417c0);
  IVar2 = objc_stub::isOn(param_3);
  lVar3 = AFStepSimulator::minStep(IVar1);
  lVar4 = AFStepSimulator::maxStep(IVar1);
  lVar5 = AFStepSimulator::mode(IVar1);
  AFStepSimulator::updateEnabled_minStep_maxStep_mode_(IVar1,(bool)IVar2,lVar3,lVar4,lVar5);
  refreshStatus(param_1);
  return;
}

