
void ___31__CSToastManager_sharedManager__block_invoke(long param_1)

{
  undefined8 uVar1;
  undefined8 uVar2;
  
  uVar2 = _objc_alloc_init(*(undefined8 *)(param_1 + 0x20));
  uVar1 = _sharedManager__sharedManager;
  _sharedManager__sharedManager = uVar2;
  (*(code *)PTR__objc_release_00124188)(uVar1);
  return;
}

