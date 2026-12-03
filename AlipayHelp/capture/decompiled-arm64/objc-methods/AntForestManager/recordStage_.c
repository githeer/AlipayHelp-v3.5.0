
/* WARNING: Function: _objc_storeStrong replaced with injection: _objc_store_fixup */
/* WARNING: Function: _objc_retainAutoreleasedReturnValue replaced with injection:
   _objc_retain_fixup */
/* Function Stack Size: 0x18 bytes */

void AntForestManager::recordStage_(ID param_1,SEL param_2,ID param_3)

{
  undefined *self;
  ID IVar1;
  ID IVar2;
  undefined8 uVar3;
  
  IVar1 = objc_stub::length(param_3);
  if ((IVar1 != 0) && (IVar1 = objc_stub::hasPrefix_(param_3,&::cf_e), (IVar1 & 1) == 0)) {
    IVar1 = (*(code *)PTR__objc_retain_00124190)(param_3);
    IVar2 = objc_stub::hasPrefix_(IVar1,&cf_6eS);
    if ((IVar2 & 1) == 0) {
      IVar2 = objc_stub::hasPrefix_(IVar1,&cf_6eS);
      if ((IVar2 & 1) != 0) {
        IVar2 = objc_stub::length(0x12b898);
        objc_stub::substringFromIndex_(IVar1,IVar2);
        (*(code *)PTR__objc_release_00124188)(IVar1);
      }
    }
    else {
      IVar2 = objc_stub::length(0x12b878);
      objc_stub::substringFromIndex_(IVar1,IVar2);
      (*(code *)PTR__objc_release_00124188)(IVar1);
    }
    IVar1 = logRecord(param_1);
    (*(code *)PTR__objc_release_00124188)();
    self = PTR__OBJC_CLASS___NSString_001416d0;
    if (IVar1 != 0) {
      uVar3 = _getCurrentDateTimeString();
      IVar1 = NSString::stringWithFormat_((ID)self,&cf_____);
      addLog_(param_1,IVar1);
      (*(code *)PTR__objc_release_00124188)(IVar1);
      (*(code *)PTR__objc_release_00124188)(uVar3);
    }
  }
  return;
}

