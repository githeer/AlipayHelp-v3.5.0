
/* WARNING: Function: _objc_storeStrong replaced with injection: _objc_store_fixup */
/* WARNING: Function: _objc_retainAutoreleasedReturnValue replaced with injection:
   _objc_retain_fixup */
/* Function Stack Size: 0x10 bytes */

ID AFStepSimulator::initPrivate(ID param_1,SEL param_2)

{
  ID IVar1;
  ID IVar2;
  undefined8 uVar3;
  undefined *local_68;
  undefined *local_58;
  ID local_30;
  undefined *local_28;
  SEL local_20;
  ID local_18;
  
  local_18 = 0;
  local_28 = PTR_AFStepSimulator_001419f8;
  local_30 = param_1;
  local_20 = param_2;
  local_18 = NSObject::init((ID)&local_30,PTR_s_init_00141678);
  if (local_18 != 0) {
    IVar1 = NSUserDefaults::standardUserDefaults((ID)PTR__OBJC_CLASS___NSUserDefaults_001416c8);
    IVar2 = NSUserDefaults::boolForKey_(IVar1,&cf_afStepSimulatorEnabled);
    *(char *)(local_18 + 8) = (char)IVar2;
    IVar2 = NSUserDefaults::objectForKey_(IVar1,&cf_afStepSimulatorMin);
    if (IVar2 == 0) {
      local_58 = &DAT_00001f40;
    }
    else {
      local_58 = (undefined *)NSUserDefaults::integerForKey_(IVar1,&cf_afStepSimulatorMin);
    }
    *(undefined **)(local_18 + 0x10) = local_58;
    (*(code *)PTR__objc_release_00124188)(IVar2);
    IVar2 = NSUserDefaults::objectForKey_(IVar1,&cf_afStepSimulatorMax);
    if (IVar2 == 0) {
      local_68 = &DAT_00002710;
    }
    else {
      local_68 = (undefined *)NSUserDefaults::integerForKey_(IVar1,&cf_afStepSimulatorMax);
    }
    *(undefined **)(local_18 + 0x18) = local_68;
    (*(code *)PTR__objc_release_00124188)(IVar2);
    IVar1 = NSUserDefaults::integerForKey_(IVar1,&cf_afStepSimulatorMode);
    *(ID *)(local_18 + 0x20) = IVar1;
    IVar1 = NSMutableSet::set((ID)PTR__OBJC_CLASS___NSMutableSet_001418d8);
    uVar3 = *(undefined8 *)(local_18 + 0x38);
    *(ID *)(local_18 + 0x38) = IVar1;
    (*(code *)PTR__objc_release_00124188)(uVar3);
    IVar1 = NSMutableSet::set((ID)PTR__OBJC_CLASS___NSMutableSet_001418d8);
    uVar3 = *(undefined8 *)(local_18 + 0x40);
    *(ID *)(local_18 + 0x40) = IVar1;
    (*(code *)PTR__objc_release_00124188)(uVar3);
  }
  IVar1 = (*(code *)PTR__objc_retain_00124190)(local_18);
  return IVar1;
}

