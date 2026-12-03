
/* WARNING: Function: _objc_retainAutoreleasedReturnValue replaced with injection:
   _objc_retain_fixup */
/* Function Stack Size: 0x10 bytes */

void AntForestStepSimulatorPanel::refreshStatus(ID param_1,SEL param_2)

{
  undefined *self;
  ID IVar1;
  ID IVar2;
  ID IVar3;
  ID self_00;
  
  self = PTR__OBJC_CLASS___NSString_001416d0;
  IVar1 = AFStepSimulator::shared((ID)PTR_AFStepSimulator_001417c0);
  IVar2 = AFStepSimulator::hookStatusText(IVar1);
  IVar3 = NSString::stringWithFormat_((ID)self,&cf_H);
  self_00 = statusLabel(param_1);
  objc_stub::setText_(self_00,IVar3);
  (*(code *)PTR__objc_release_00124188)(self_00);
  (*(code *)PTR__objc_release_00124188)(IVar3);
  (*(code *)PTR__objc_release_00124188)(IVar2);
  (*(code *)PTR__objc_release_00124188)(IVar1);
  return;
}

