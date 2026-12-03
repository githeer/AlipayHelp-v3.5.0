
/* WARNING: Function: _objc_autoreleaseReturnValue replaced with injection: _objc_retain_fixup */
/* WARNING: Function: _objc_retainAutoreleasedReturnValue replaced with injection:
   _objc_retain_fixup */
/* WARNING: Function: _objc_storeStrong replaced with injection: _objc_store_fixup */
/* Function Stack Size: 0x10 bytes */

ID AntForestManager::lastManorFarmId(ID param_1,SEL param_2)

{
  ID IVar1;
  ID self;
  undefined8 uVar2;
  ID local_18;
  
  IVar1 = objc_stub::length(*(ID *)(param_1 + 0x48));
  if (IVar1 == 0) {
    IVar1 = NSUserDefaults::standardUserDefaults((ID)PTR__OBJC_CLASS___NSUserDefaults_001416c8);
    self = NSUserDefaults::stringForKey_(IVar1,&cf_antforest_lastManorFarmId);
    (*(code *)PTR__objc_release_00124188)(IVar1);
    IVar1 = NSUserDefaults::length(self);
    if (IVar1 == 0) {
      local_18 = 0;
    }
    else {
      IVar1 = NSUserDefaults::copy(self);
      uVar2 = *(undefined8 *)(param_1 + 0x48);
      *(ID *)(param_1 + 0x48) = IVar1;
      (*(code *)PTR__objc_release_00124188)(uVar2);
      local_18 = (*(code *)PTR__objc_retain_00124190)(*(undefined8 *)(param_1 + 0x48));
    }
  }
  else {
    local_18 = (*(code *)PTR__objc_retain_00124190)(*(undefined8 *)(param_1 + 0x48));
  }
  return local_18;
}

