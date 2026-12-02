
/* WARNING: Function: _objc_storeStrong replaced with injection: _objc_store_fixup */
/* WARNING: Function: _objc_retainAutoreleasedReturnValue replaced with injection:
   _objc_retain_fixup */
/* Function Stack Size: 0x10 bytes */

ID AntForestExtModules::init(ID param_1,SEL param_2)

{
  ID IVar1;
  undefined8 uVar2;
  ID local_30;
  undefined *local_28;
  SEL local_20;
  ID local_18;
  
  local_18 = 0;
  local_28 = PTR_AntForestExtModules_001419f0;
  local_30 = param_1;
  local_20 = param_2;
  local_18 = NSObject::init((ID)&local_30,PTR_s_init_00141678);
  if (local_18 != 0) {
    IVar1 = NSMapTable::strongToWeakObjectsMapTable((ID)PTR__OBJC_CLASS___NSMapTable_00141960);
    uVar2 = *(undefined8 *)(local_18 + 0x10);
    *(ID *)(local_18 + 0x10) = IVar1;
    (*(code *)PTR__objc_release_00124188)(uVar2);
    IVar1 = NSMutableDictionary::dictionary((ID)PTR__OBJC_CLASS___NSMutableDictionary_00141868);
    uVar2 = *(undefined8 *)(local_18 + 0x18);
    *(ID *)(local_18 + 0x18) = IVar1;
    (*(code *)PTR__objc_release_00124188)(uVar2);
    IVar1 = NSMutableDictionary::dictionary((ID)PTR__OBJC_CLASS___NSMutableDictionary_00141868);
    uVar2 = *(undefined8 *)(local_18 + 0x20);
    *(ID *)(local_18 + 0x20) = IVar1;
    (*(code *)PTR__objc_release_00124188)(uVar2);
    IVar1 = NSMutableDictionary::dictionary((ID)PTR__OBJC_CLASS___NSMutableDictionary_00141868);
    uVar2 = *(undefined8 *)(local_18 + 0x28);
    *(ID *)(local_18 + 0x28) = IVar1;
    (*(code *)PTR__objc_release_00124188)(uVar2);
    *(undefined1 *)(local_18 + 8) = 0;
  }
  IVar1 = (*(code *)PTR__objc_retain_00124190)(local_18);
  return IVar1;
}

