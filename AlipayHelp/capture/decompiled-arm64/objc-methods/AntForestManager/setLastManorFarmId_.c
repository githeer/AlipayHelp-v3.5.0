
/* WARNING: Function: _objc_storeStrong replaced with injection: _objc_store_fixup */
/* WARNING: Function: _objc_retainAutoreleasedReturnValue replaced with injection:
   _objc_retain_fixup */
/* Function Stack Size: 0x18 bytes */

void AntForestManager::setLastManorFarmId_(ID param_1,SEL param_2,ID param_3)

{
  ID IVar1;
  undefined8 uVar2;
  
  IVar1 = objc_stub::copy(param_3);
  uVar2 = *(undefined8 *)(param_1 + 0x48);
  *(ID *)(param_1 + 0x48) = IVar1;
  (*(code *)PTR__objc_release_00124188)(uVar2);
  IVar1 = objc_stub::length(*(ID *)(param_1 + 0x48));
  if (IVar1 != 0) {
    IVar1 = NSUserDefaults::standardUserDefaults((ID)PTR__OBJC_CLASS___NSUserDefaults_001416c8);
    NSUserDefaults::setObject_forKey_
              (IVar1,*(undefined8 *)(param_1 + 0x48),&cf_antforest_lastManorFarmId);
    (*(code *)PTR__objc_release_00124188)(IVar1);
    IVar1 = NSUserDefaults::standardUserDefaults((ID)PTR__OBJC_CLASS___NSUserDefaults_001416c8);
    NSUserDefaults::synchronize(IVar1);
    (*(code *)PTR__objc_release_00124188)(IVar1);
  }
  return;
}

