
void ___25__AFStepSimulator_shared__block_invoke(long param_1)

{
  undefined8 uVar1;
  ID IVar2;
  
  IVar2 = _objc_alloc(*(undefined8 *)(param_1 + 0x20));
  IVar2 = objc_stub::initPrivate(IVar2);
  uVar1 = _shared_instance;
  _shared_instance = IVar2;
  (*(code *)PTR__objc_release_00124188)(uVar1);
  return;
}

