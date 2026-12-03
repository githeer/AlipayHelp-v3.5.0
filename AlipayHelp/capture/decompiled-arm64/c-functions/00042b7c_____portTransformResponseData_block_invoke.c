
/* WARNING: Function: _objc_retainAutoreleasedReturnValue replaced with injection:
   _objc_retain_fixup */

void ___portTransformResponseData_block_invoke(void)

{
  undefined8 uVar1;
  ID IVar2;
  undefined8 uVar3;
  
  IVar2 = NSMutableDictionary::dictionary((ID)PTR__OBJC_CLASS___NSMutableDictionary_00141868);
  uVar1 = _portTransformResponseData_sRespKeyTime;
  _portTransformResponseData_sRespKeyTime = IVar2;
  (*(code *)PTR__objc_release_00124188)(uVar1);
  uVar3 = _objc_alloc_init(PTR__OBJC_CLASS___NSLock_001418c0);
  uVar1 = _portTransformResponseData_sRespKeyLock;
  _portTransformResponseData_sRespKeyLock = uVar3;
  (*(code *)PTR__objc_release_00124188)(uVar1);
  return;
}

