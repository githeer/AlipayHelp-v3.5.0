
/* WARNING: Function: _objc_storeStrong replaced with injection: _objc_store_fixup */
/* WARNING: Function: _objc_retainAutoreleasedReturnValue replaced with injection:
   _objc_retain_fixup */
/* Function Stack Size: 0x18 bytes */

void AntForestManager::setMyUserId_(ID param_1,SEL param_2,ID param_3)

{
  undefined8 uVar1;
  ulong uVar2;
  ID IVar3;
  
  uVar1 = _objc_opt_class(PTR__OBJC_CLASS___NSString_001416d0);
  uVar2 = _objc_opt_isKindOfClass(param_3,uVar1);
  if (((uVar2 & 1) != 0) && (IVar3 = objc_stub::length(param_3), IVar3 != 0)) {
    IVar3 = objc_stub::copy(param_3);
    uVar1 = *(undefined8 *)(param_1 + 0x40);
    *(ID *)(param_1 + 0x40) = IVar3;
    (*(code *)PTR__objc_release_00124188)(uVar1);
    IVar3 = NSUserDefaults::standardUserDefaults((ID)PTR__OBJC_CLASS___NSUserDefaults_001416c8);
    NSUserDefaults::setObject_forKey_(IVar3,*(undefined8 *)(param_1 + 0x40),&cf_lastKnownUserId);
    (*(code *)PTR__objc_release_00124188)(IVar3);
    IVar3 = NSUserDefaults::standardUserDefaults((ID)PTR__OBJC_CLASS___NSUserDefaults_001416c8);
    NSUserDefaults::synchronize(IVar3);
    (*(code *)PTR__objc_release_00124188)(IVar3);
  }
  return;
}

