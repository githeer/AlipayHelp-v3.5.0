
/* WARNING: Function: _objc_storeStrong replaced with injection: _objc_store_fixup */
/* WARNING: Function: _objc_autoreleaseReturnValue replaced with injection: _objc_retain_fixup */
/* WARNING: Function: _objc_retainAutoreleasedReturnValue replaced with injection:
   _objc_retain_fixup */
/* Function Stack Size: 0x18 bytes */

ID AntForestManager::friendDisplayNameForUser_(ID param_1,SEL param_2,ID param_3)

{
  bool bVar1;
  ID IVar2;
  ID IVar3;
  undefined8 uVar4;
  ulong uVar5;
  ID self;
  cfstringStruct *pcVar6;
  cfstringStruct *local_100;
  cfstringStruct *local_f8;
  ID local_e8;
  ID local_d0;
  bool local_91;
  cfstringStruct *local_90;
  ID local_80;
  cfstringStruct *local_78;
  ID local_68;
  ID local_58;
  ID local_28;
  
  IVar2 = objc_stub::length(param_3);
  if (IVar2 == 0) {
    local_28 = (*(code *)PTR__objc_retain_00124190)(&cf__YS);
  }
  else {
    IVar2 = myUserId(param_1);
    IVar3 = objc_stub::isEqualToString_(param_3);
    (*(code *)PTR__objc_release_00124188)(IVar2);
    if ((IVar3 & 1) == 0) {
      IVar2 = friendsName(param_1);
      IVar3 = objc_stub::objectForKeyedSubscript_(IVar2,param_3);
      uVar4 = _objc_opt_class(PTR__OBJC_CLASS___NSDictionary_00141748);
      uVar5 = _objc_opt_isKindOfClass(IVar3,uVar4);
      bVar1 = (uVar5 & 1) == 0;
      if (bVar1) {
        local_d0 = 0;
      }
      else {
        local_58 = friendsName(param_1);
        local_d0 = objc_stub::objectForKeyedSubscript_(local_58,param_3);
        local_68 = local_d0;
      }
      self = (*(code *)PTR__objc_retain_00124190)(local_d0);
      if (!bVar1) {
        (*(code *)PTR__objc_release_00124188)(local_68);
        (*(code *)PTR__objc_release_00124188)(local_58);
      }
      (*(code *)PTR__objc_release_00124188)(IVar3);
      (*(code *)PTR__objc_release_00124188)(IVar2);
      IVar2 = objc_stub::objectForKeyedSubscript_(self,&cf_displayName);
      uVar4 = _objc_opt_class(PTR__OBJC_CLASS___NSString_001416d0);
      uVar5 = _objc_opt_isKindOfClass(IVar2,uVar4);
      bVar1 = (uVar5 & 1) == 0;
      if (bVar1) {
        local_e8 = 0;
      }
      else {
        local_e8 = objc_stub::objectForKeyedSubscript_(self,&cf_displayName);
        local_80 = local_e8;
      }
      local_78 = (cfstringStruct *)(*(code *)PTR__objc_retain_00124190)(local_e8);
      if (!bVar1) {
        (*(code *)PTR__objc_release_00124188)(local_80);
      }
      (*(code *)PTR__objc_release_00124188)(IVar2);
      IVar2 = objc_stub::length((ID)local_78);
      if (IVar2 == 0) {
        IVar2 = objc_stub::objectForKeyedSubscript_(self,&cf_name);
        uVar4 = _objc_opt_class(PTR__OBJC_CLASS___NSString_001416d0);
        uVar5 = _objc_opt_isKindOfClass(IVar2,uVar4);
        local_91 = (uVar5 & 1) == 0;
        if (local_91) {
          local_f8 = (cfstringStruct *)0x0;
        }
        else {
          local_f8 = (cfstringStruct *)objc_stub::objectForKeyedSubscript_(self,&cf_name);
          local_90 = local_f8;
        }
        local_91 = !local_91;
        local_78 = local_f8;
        if (local_91) {
          (*(code *)PTR__objc_release_00124188)(local_90);
        }
        (*(code *)PTR__objc_release_00124188)(IVar2);
      }
      IVar2 = objc_stub::length((ID)local_78);
      if (IVar2 == 0) {
        pcVar6 = (cfstringStruct *)
                 extractNameFromDictionary_((ID)PTR_AntForestManager_001416e8,self);
        (*(code *)PTR__objc_release_00124188)(local_78);
        local_78 = pcVar6;
      }
      IVar2 = objc_stub::length((ID)local_78);
      if (IVar2 == 0) {
        local_100 = &cf__YS;
      }
      else {
        local_100 = local_78;
      }
      local_28 = (*(code *)PTR__objc_retain_00124190)(local_100);
    }
    else {
      local_28 = (*(code *)PTR__objc_retain_00124190)(&cf__);
    }
  }
  return local_28;
}

