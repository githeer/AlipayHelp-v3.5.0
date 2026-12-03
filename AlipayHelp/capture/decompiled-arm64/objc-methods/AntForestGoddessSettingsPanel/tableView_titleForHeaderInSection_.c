
/* WARNING: Function: _objc_storeStrong replaced with injection: _objc_store_fixup */
/* WARNING: Function: _objc_retainAutoreleasedReturnValue replaced with injection:
   _objc_retain_fixup */
/* WARNING: Function: _objc_autoreleaseReturnValue replaced with injection: _objc_retain_fixup */
/* Function Stack Size: 0x20 bytes */

ID AntForestGoddessSettingsPanel::tableView_titleForHeaderInSection_
             (ID param_1,SEL param_2,ID param_3,long_long param_4)

{
  ID self;
  ID self_00;
  ID IVar1;
  
  self = sections(param_1);
  self_00 = objc_stub::objectAtIndexedSubscript_(self,param_4);
  IVar1 = objc_stub::objectForKeyedSubscript_(self_00,&cf_t);
  (*(code *)PTR__objc_release_00124188)(self_00);
  (*(code *)PTR__objc_release_00124188)(self);
  return IVar1;
}

