
/* WARNING: Function: _objc_storeStrong replaced with injection: _objc_store_fixup */
/* WARNING: Function: _objc_retainAutoreleasedReturnValue replaced with injection:
   _objc_retain_fixup */
/* WARNING: Function: _objc_autoreleaseReturnValue replaced with injection: _objc_retain_fixup */
/* WARNING: Restarted to delay deadcode elimination for space: stack */
/* Function Stack Size: 0x18 bytes */

ID AntForestManager::waterDisplayNameForUser_(ID param_1,SEL param_2,ID param_3)

{
  bool bVar1;
  bool bVar2;
  bool bVar3;
  ID IVar4;
  ID IVar5;
  undefined8 uVar6;
  ulong uVar7;
  ID IVar8;
  ID local_108;
  ID local_f8;
  ID local_e8;
  ID local_b8;
  ID local_a8;
  ID local_80;
  ID local_60;
  ID local_50;
  ID local_28;
  
  IVar4 = friendsName(param_1);
  IVar5 = objc_stub::objectForKeyedSubscript_(IVar4,param_3);
  uVar6 = _objc_opt_class(PTR__OBJC_CLASS___NSDictionary_00141748);
  uVar7 = _objc_opt_isKindOfClass(IVar5,uVar6);
  bVar1 = (uVar7 & 1) == 0;
  if (bVar1) {
    local_e8 = 0;
  }
  else {
    local_50 = friendsName(param_1);
    local_e8 = objc_stub::objectForKeyedSubscript_(local_50,param_3);
    local_60 = local_e8;
  }
  IVar8 = (*(code *)PTR__objc_retain_00124190)(local_e8);
  if (!bVar1) {
    (*(code *)PTR__objc_release_00124188)(local_60);
    (*(code *)PTR__objc_release_00124188)(local_50);
  }
  (*(code *)PTR__objc_release_00124188)(IVar5);
  (*(code *)PTR__objc_release_00124188)(IVar4);
  IVar4 = extractNameFromDictionary_((ID)PTR_AntForestManager_001416e8,IVar8);
  IVar5 = objc_stub::length(IVar4);
  if (IVar5 == 0) {
    local_28 = (*(code *)PTR__objc_retain_00124190)(&cf__YS);
  }
  else {
    IVar5 = objc_stub::length(IVar4);
    bVar3 = false;
    bVar2 = false;
    bVar1 = false;
    if (IVar5 == 1) {
      local_f8 = objc_stub::stringByAppendingString_(IVar4,0,&cf____);
      bVar3 = true;
      local_80 = local_f8;
    }
    else {
      local_108 = objc_stub::length(IVar4);
      if (2 < local_108) {
        local_108 = 2;
      }
      local_a8 = objc_stub::substringToIndex_(IVar4,local_108);
      bVar2 = true;
      local_f8 = objc_stub::stringByAppendingString_(local_a8,&cf____);
      bVar1 = true;
      local_b8 = local_f8;
    }
    local_28 = (*(code *)PTR__objc_retain_00124190)(local_f8);
    if (bVar1) {
      (*(code *)PTR__objc_release_00124188)(local_b8);
    }
    if (bVar2) {
      (*(code *)PTR__objc_release_00124188)(local_a8);
    }
    if (bVar3) {
      (*(code *)PTR__objc_release_00124188)(local_80);
    }
  }
  return local_28;
}

