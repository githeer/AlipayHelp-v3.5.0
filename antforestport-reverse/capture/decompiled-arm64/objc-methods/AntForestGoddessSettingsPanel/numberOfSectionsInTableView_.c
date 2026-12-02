
/* WARNING: Function: _objc_storeStrong replaced with injection: _objc_store_fixup */
/* WARNING: Function: _objc_retainAutoreleasedReturnValue replaced with injection:
   _objc_retain_fixup */
/* Function Stack Size: 0x18 bytes */

long_long AntForestGoddessSettingsPanel::numberOfSectionsInTableView_
                    (ID param_1,SEL param_2,ID param_3)

{
  ID self;
  ID IVar1;
  
  self = sections(param_1);
  IVar1 = objc_stub::count(self);
  (*(code *)PTR__objc_release_00124188)(self);
  return IVar1;
}

