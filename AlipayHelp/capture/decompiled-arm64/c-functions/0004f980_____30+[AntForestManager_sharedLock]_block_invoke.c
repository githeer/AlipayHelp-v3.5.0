
void ___30__AntForestManager_sharedLock__block_invoke(void)

{
  undefined8 uVar1;
  undefined8 uVar2;
  
  uVar2 = _objc_alloc_init(PTR__OBJC_CLASS___NSLock_001418c0);
  uVar1 = _sharedLock_sharedLock;
  _sharedLock_sharedLock = uVar2;
  (*(code *)PTR__objc_release_00124188)(uVar1);
  return;
}

