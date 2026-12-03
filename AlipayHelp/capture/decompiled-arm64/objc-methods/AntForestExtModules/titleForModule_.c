
/* WARNING: Function: _objc_storeStrong replaced with injection: _objc_store_fixup */
/* WARNING: Function: _objc_retainAutoreleasedReturnValue replaced with injection:
   _objc_retain_fixup */
/* WARNING: Function: _objc_autoreleaseReturnValue replaced with injection: _objc_retain_fixup */
/* Function Stack Size: 0x18 bytes */

ID AntForestExtModules::titleForModule_(ID param_1,SEL param_2,ID param_3)

{
  ID IVar1;
  ID IVar2;
  ID local_60;
  cfstringStruct *local_48;
  
  IVar1 = _AFXExtMeta();
  if (param_3 == 0) {
    local_48 = &cf___;
  }
  else {
    local_48 = (cfstringStruct *)param_3;
  }
  IVar2 = objc_stub::objectForKeyedSubscript_(IVar1,local_48);
  (*(code *)PTR__objc_release_00124188)(IVar1);
  IVar1 = objc_stub::objectForKeyedSubscript_(IVar2,&cf_title);
  if (IVar1 == 0) {
    local_60 = param_3;
  }
  else {
    local_60 = IVar1;
  }
  IVar2 = (*(code *)PTR__objc_retain_00124190)(local_60);
  (*(code *)PTR__objc_release_00124188)(IVar1);
  return IVar2;
}

