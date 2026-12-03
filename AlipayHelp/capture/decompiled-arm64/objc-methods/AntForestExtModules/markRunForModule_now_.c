
/* WARNING: Function: _objc_storeStrong replaced with injection: _objc_store_fixup */
/* WARNING: Function: _objc_retainAutoreleasedReturnValue replaced with injection:
   _objc_retain_fixup */
/* Function Stack Size: 0x20 bytes */

void AntForestExtModules::markRunForModule_now_(ID param_1,SEL param_2,ID param_3,double param_4)

{
  ID IVar1;
  ID IVar2;
  ID IVar3;
  ID IVar4;
  long local_c8;
  bool local_89;
  ID local_88;
  cfstringStruct *local_48;
  cfstringStruct *local_40;
  ID local_38;
  ID local_30;
  long local_28;
  
  local_28 = *(long *)PTR____stack_chk_guard_00124230;
  IVar1 = NSNumber::numberWithDouble_((ID)PTR__OBJC_CLASS___NSNumber_001417d0,param_4);
  IVar2 = lastRun(param_1);
  objc_stub::setObject_forKeyedSubscript_(IVar2,IVar1,param_3);
  (*(code *)PTR__objc_release_00124188)(IVar2);
  (*(code *)PTR__objc_release_00124188)(IVar1);
  IVar1 = todayKey(param_1);
  IVar2 = daily(param_1);
  IVar3 = objc_stub::objectForKeyedSubscript_(IVar2,param_3);
  (*(code *)PTR__objc_release_00124188)(IVar2);
  IVar2 = objc_stub::objectForKeyedSubscript_(IVar3,&cf_day);
  IVar4 = objc_stub::isEqualToString_(IVar2,IVar1);
  local_89 = (IVar4 & 1) == 0;
  if (local_89) {
    local_c8 = 1;
  }
  else {
    local_88 = objc_stub::objectForKeyedSubscript_(IVar3,&cf_count);
    IVar3 = objc_stub::integerValue(local_88);
    local_c8 = IVar3 + 1;
  }
  local_89 = !local_89;
  if (local_89) {
    (*(code *)PTR__objc_release_00124188)(local_88);
  }
  (*(code *)PTR__objc_release_00124188)(IVar2);
  local_48 = &cf_day;
  local_40 = &cf_count;
  local_38 = IVar1;
  IVar1 = NSNumber::numberWithInteger_((ID)PTR__OBJC_CLASS___NSNumber_001417d0,local_c8);
  local_30 = IVar1;
  IVar2 = NSDictionary::dictionaryWithObjects_forKeys_count_
                    ((ID)PTR__OBJC_CLASS___NSDictionary_00141748,&local_38,&local_48,2);
  IVar3 = daily(param_1);
  objc_stub::setObject_forKeyedSubscript_(IVar3,IVar2,param_3);
  (*(code *)PTR__objc_release_00124188)(IVar3);
  (*(code *)PTR__objc_release_00124188)(IVar2);
  (*(code *)PTR__objc_release_00124188)(IVar1);
  if (*(long *)PTR____stack_chk_guard_00124230 - local_28 != 0) {
                    /* WARNING: Subroutine does not return */
    ___stack_chk_fail(*(long *)PTR____stack_chk_guard_00124230 - local_28);
  }
  return;
}

