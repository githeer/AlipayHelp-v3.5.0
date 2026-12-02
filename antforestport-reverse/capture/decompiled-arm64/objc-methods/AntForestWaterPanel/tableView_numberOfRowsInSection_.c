
/* WARNING: Function: _objc_storeStrong replaced with injection: _objc_store_fixup */
/* WARNING: Function: _objc_retainAutoreleasedReturnValue replaced with injection:
   _objc_retain_fixup */
/* Function Stack Size: 0x20 bytes */

long_long AntForestWaterPanel::tableView_numberOfRowsInSection_
                    (ID param_1,SEL param_2,ID param_3,long_long param_4)

{
  ID self;
  ID IVar1;
  
  self = filteredFriendIds(param_1);
  IVar1 = objc_stub::count(self);
  (*(code *)PTR__objc_release_00124188)(self);
  return IVar1;
}

