
/* WARNING: Function: _objc_retainAutoreleasedReturnValue replaced with injection:
   _objc_retain_fixup */
/* WARNING: Function: _objc_storeStrong replaced with injection: _objc_store_fixup */
/* WARNING: Function: _objc_autoreleaseReturnValue replaced with injection: _objc_retain_fixup */
/* Function Stack Size: 0x14 bytes */

ID AntForestManager::getNumberRandom_(ID param_1,SEL param_2,int param_3)

{
  ID IVar1;
  int local_34;
  ID local_30;
  
  local_30 = (*(code *)PTR__objc_retain_00124190)(&cf___);
  for (local_34 = 0; local_34 < (int)param_3; local_34 = local_34 + 1) {
    _arc4random();
    IVar1 = objc_stub::stringByAppendingFormat_(local_30,&cf__i);
    (*(code *)PTR__objc_release_00124188)(local_30);
    local_30 = IVar1;
  }
  IVar1 = (*(code *)PTR__objc_retain_00124190)(local_30);
  return IVar1;
}

