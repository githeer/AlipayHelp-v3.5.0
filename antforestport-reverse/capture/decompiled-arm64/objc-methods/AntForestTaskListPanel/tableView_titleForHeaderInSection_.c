
/* WARNING: Function: _objc_storeStrong replaced with injection: _objc_store_fixup */
/* WARNING: Function: _objc_retainAutoreleasedReturnValue replaced with injection:
   _objc_retain_fixup */
/* WARNING: Function: _objc_autoreleaseReturnValue replaced with injection: _objc_retain_fixup */
/* Function Stack Size: 0x20 bytes */

ID AntForestTaskListPanel::tableView_titleForHeaderInSection_
             (ID param_1,SEL param_2,ID param_3,long_long param_4)

{
  bool bVar1;
  undefined *self;
  ID IVar2;
  ID IVar3;
  ID self_00;
  ID self_01;
  ID local_18;
  
  bVar1 = true;
  if (-1 < (long)param_4) {
    IVar2 = levels(param_1);
    IVar3 = objc_stub::count(IVar2);
    bVar1 = (long)IVar3 <= (long)param_4;
    (*(code *)PTR__objc_release_00124188)(IVar2);
  }
  self = PTR__OBJC_CLASS___NSString_001416d0;
  if (bVar1) {
    local_18 = 0;
  }
  else {
    IVar2 = levelTitles(param_1);
    IVar3 = objc_stub::objectAtIndexedSubscript_(IVar2,param_4);
    self_00 = levels(param_1);
    self_01 = objc_stub::objectAtIndexedSubscript_(self_00,param_4);
    objc_stub::count(self_01);
    local_18 = NSString::stringWithFormat_((ID)self,&::cf__);
    (*(code *)PTR__objc_release_00124188)(self_01);
    (*(code *)PTR__objc_release_00124188)(self_00);
    (*(code *)PTR__objc_release_00124188)(IVar3);
    (*(code *)PTR__objc_release_00124188)(IVar2);
  }
  return local_18;
}

