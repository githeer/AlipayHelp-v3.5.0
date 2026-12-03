
/* WARNING: Function: _objc_storeStrong replaced with injection: _objc_store_fixup */
/* WARNING: Function: _objc_retainAutoreleasedReturnValue replaced with injection:
   _objc_retain_fixup */
/* WARNING: Function: _objc_autoreleaseReturnValue replaced with injection: _objc_retain_fixup */
/* Function Stack Size: 0x18 bytes */

ID AntForestManager::getUserName_(ID param_1,SEL param_2,ID param_3)

{
  ID IVar1;
  cfstringStruct *local_80;
  cfstringStruct *local_70;
  
  local_70 = (cfstringStruct *)friendDisplayNameForUser_(param_1,param_3);
  if (local_70 == (cfstringStruct *)0x0) {
    if (param_3 == 0) {
      local_80 = &cf___;
    }
    else {
      local_80 = (cfstringStruct *)param_3;
    }
    local_70 = local_80;
  }
  IVar1 = (*(code *)PTR__objc_retain_00124190)(local_70);
  return IVar1;
}

