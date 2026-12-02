
/* WARNING: Function: _objc_retainAutoreleasedReturnValue replaced with injection:
   _objc_retain_fixup */
/* Function Stack Size: 0x10 bytes */

void AntForestSettingsPanel::showStepSimulator(ID param_1,SEL param_2)

{
  ID self;
  undefined8 uVar1;
  
  self = objc_stub::navigationController(param_1);
  uVar1 = _objc_alloc_init(PTR_AntForestStepSimulatorPanel_00141808);
  objc_stub::pushViewController_animated_(self,uVar1,1);
  (*(code *)PTR__objc_release_00124188)(uVar1);
  (*(code *)PTR__objc_release_00124188)(self);
  return;
}

